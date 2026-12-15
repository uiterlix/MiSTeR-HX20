// HX-20 deck view: the machine's top deck as a 1920x1080 HDMI picture,
// with the live LCD drawn into the LCD window of the photo.
//
// boot2.rom (made by tools/make_deck.py) is loaded by MiSTer at core start
// (ioctl index 0x80) and copied unchanged into DDR3 at 0x30000000:
//
//   0         1920x1080 RGB565 little-endian: the framebuffer itself
//   4147200   600x160 RGB565: a copy of the photo under the LCD dot area
//   4339200   32-byte trailer: "HX20DECK", LCD x (LE16), LCD y (LE16)
//
// The framework's scaler shows the framebuffer on HDMI (FB_EN). About 120
// times a second this module repaints the 600x160 LCD area: each LCD dot is
// 5x5 pixels, and an "on" dot darkens the photo's own glass under it
// (4x4 dark, a lighter 1-pixel edge as the gap of the dot matrix), so the
// glass keeps its real colour and texture.
//
// The dots come from the normal video scan: once per frame, on the middle
// line of each LCD dot row, the dot under the scan position is sampled and
// a whole 120-dot row is stored at the end of the row.

module hx20_deck (
    input  wire        clk,
    input  wire        reset,

    // boot2.rom download (only bytes of index 0x80)
    input  wire        dl,
    input  wire        dl_wr,
    input  wire [26:0] dl_addr,
    input  wire  [7:0] dl_data,
    output wire        dl_wait,

    // LCD dot capture from the video scan
    input  wire        cap,
    input  wire        cap_bit,
    input  wire  [6:0] cap_x,
    input  wire  [4:0] cap_y,

    output reg         ready,

    output wire  [7:0] DDRAM_BURSTCNT,
    output wire [28:0] DDRAM_ADDR,
    input  wire        DDRAM_BUSY,
    input  wire [63:0] DDRAM_DOUT,
    input  wire        DDRAM_DOUT_READY,
    output wire        DDRAM_RD,
    output wire [63:0] DDRAM_DIN,
    output wire  [7:0] DDRAM_BE,
    output wire        DDRAM_WE
);

localparam [28:0] BASE_W   = 29'h0600_0000;   // byte address 0x30000000
localparam [28:0] SHADOW_W = 29'd518400;      // 4147200 / 8
localparam [26:0] TRAILER  = 27'd4339200;
localparam  [7:0] SEG      = 8'd50;           // words per burst, 3 per row
localparam [18:0] REPAINT  = 19'd416666;      // 50 MHz / 120

// ---------------------------------------------------------------- capture
reg [119:0] rowmem [0:31];
reg [119:0] cap_sr;
always @(posedge clk) begin
    if (cap) begin
        cap_sr <= {cap_bit, cap_sr[119:1]};
        if (cap_x == 7'd119) rowmem[cap_y] <= {cap_bit, cap_sr[119:1]};
    end
end

reg   [4:0] dot_row;
reg [119:0] rowq;
always @(posedge clk) rowq <= rowmem[dot_row];

// ---------------------------------------------------------------- download
reg        dl_q;
reg        dl_pend;
reg [55:0] dl_bytes;
reg [63:0] dl_wdata;
reg [23:0] dl_waddr;
reg [63:0] magic;
reg [15:0] tr_x, tr_y;
reg  [9:0] lcd_x4;          // LCD x / 4 (x is a multiple of 4)
reg [10:0] lcd_y;

assign dl_wait = dl_pend;

// ---------------------------------------------------------------- painter
localparam S_IDLE = 4'd0, S_DLW = 4'd1, S_ROW0 = 4'd2, S_ROW = 4'd3,
           S_SEG = 4'd4, S_RDREQ = 4'd5, S_RDDATA = 4'd6, S_WRSTART = 4'd7,
           S_WR = 4'd8;
reg  [3:0] state;

reg [28:0] addr_r;
reg  [7:0] bc_r;
reg        rd_r, we_r;

reg  [7:0] row;             // 0..159
reg  [2:0] sub_y;           // 0..4
reg  [1:0] seg;             // 0..2
reg [28:0] fb_row_w;        // first word of this row in the framebuffer
reg [28:0] fb_w;            // next segment's framebuffer word
reg [28:0] sh_w;            // next segment's shadow word
reg [18:0] timer;

reg [119:0] rowbits;        // bit 0 = dot under the current pixel
reg  [2:0] sub_x;           // 0..4
reg [63:0] lb [0:49];
reg  [5:0] wi;              // words received in this segment
reg  [5:0] wptr;            // words written in this segment
reg [63:0] lb_q;
reg [63:0] dq;
reg        vq;

wire       wr_accept = we_r && !DDRAM_BUSY;
wire [5:0] lb_ra = (state == S_WR && wr_accept) ? wptr + 6'd1 : wptr;
always @(posedge clk) lb_q <= lb[lb_ra];

function [15:0] shade(input [15:0] p, input dark);
    reg [8:0] r9, b9;
    reg [9:0] g10;
    reg [4:0] rd, bd;
    reg [5:0] gd;
    reg [5:0] rm, bm;
    reg [6:0] gm;
    begin
        r9  = p[15:11] * 4'd9;          // x 9/32: the dark of an "on" dot
        g10 = p[10:5]  * 4'd9;
        b9  = p[4:0]   * 4'd9;
        rd  = r9[8:5];
        gd  = g10[9:5];
        bd  = b9[8:5];
        rm  = p[15:11] + rd;            // half-way: the gap between dots
        gm  = p[10:5]  + gd;
        bm  = p[4:0]   + bd;
        if (dark) shade = {rd, gd, bd};
        else      shade = {rm[5:1], gm[6:1], bm[5:1]};
    end
endfunction

// One output word: 4 pixels, sub-columns sub_x .. sub_x+3 (wrapping at 5)
reg [63:0] out_word;
always @(*) begin : compose
    integer i;
    reg [2:0] s;
    reg       on;
    reg [15:0] p;
    for (i = 0; i < 4; i = i + 1) begin
        p = dq[16*i +: 16];
        if (sub_x + i < 5) begin s = sub_x + i;     on = rowbits[0]; end
        else               begin s = sub_x + i - 5; on = rowbits[1]; end
        out_word[16*i +: 16] = on ? shade(p, (s != 3'd4) && (sub_y != 3'd4)) : p;
    end
end

always @(posedge clk) begin
    if (reset) begin
        state   <= S_IDLE;
        rd_r    <= 1'b0;
        we_r    <= 1'b0;
        dl_q    <= 1'b0;
        dl_pend <= 1'b0;
        ready   <= 1'b0;
        timer   <= 19'd0;
        vq      <= 1'b0;
    end else begin
        // -------- download bytes
        dl_q <= dl;
        if (dl && !dl_q) begin
            ready <= 1'b0;
            magic <= 64'd0;
        end
        if (dl && dl_wr) begin
            if (dl_addr[2:0] == 3'd7) begin
                dl_wdata <= {dl_data, dl_bytes};
                dl_waddr <= dl_addr[26:3];
                dl_pend  <= 1'b1;
            end else begin
                dl_bytes[8*dl_addr[2:0] +: 8] <= dl_data;
            end
            if (dl_addr >= TRAILER && dl_addr < TRAILER + 27'd8)
                magic[8*(dl_addr - TRAILER) +: 8] <= dl_data;
            if (dl_addr == TRAILER + 27'd8)  tr_x[7:0]  <= dl_data;
            if (dl_addr == TRAILER + 27'd9)  tr_x[15:8] <= dl_data;
            if (dl_addr == TRAILER + 27'd10) tr_y[7:0]  <= dl_data;
            if (dl_addr == TRAILER + 27'd11) tr_y[15:8] <= dl_data;
        end
        if (!dl && dl_q && magic == "KCED02XH") begin
            // "HX20DECK" read as a little-endian 64-bit number
            ready  <= 1'b1;
            lcd_x4 <= tr_x[11:2];
            lcd_y  <= tr_y[10:0];
        end

        if (timer != 19'd0) timer <= timer - 19'd1;

        // -------- segment data in: shade and store
        dq <= DDRAM_DOUT;
        vq <= DDRAM_DOUT_READY;
        if (vq) begin
            lb[wi] <= out_word;
            wi <= wi + 6'd1;
            if (sub_x == 3'd0) sub_x <= 3'd4;
            else begin
                sub_x   <= sub_x - 3'd1;
                rowbits <= {1'b0, rowbits[119:1]};
            end
        end

        // -------- DDR3 sequencer
        case (state)
        S_IDLE: begin
            if (dl_pend) begin
                addr_r <= BASE_W + dl_waddr;
                bc_r   <= 8'd1;
                we_r   <= 1'b1;
                state  <= S_DLW;
            end else if (ready && !dl && timer == 19'd0) begin
                row      <= 8'd0;
                sub_y    <= 3'd0;
                dot_row  <= 5'd0;
                fb_row_w <= BASE_W + lcd_y * 11'd480 + lcd_x4;
                fb_w     <= BASE_W + lcd_y * 11'd480 + lcd_x4;
                sh_w     <= BASE_W + SHADOW_W;
                state    <= S_ROW0;
            end
        end
        S_DLW: if (!DDRAM_BUSY) begin
            we_r    <= 1'b0;
            dl_pend <= 1'b0;
            state   <= S_IDLE;
        end
        S_ROW0: state <= S_ROW;            // rowq follows dot_row
        S_ROW: begin
            rowbits <= rowq;
            sub_x   <= 3'd0;
            seg     <= 2'd0;
            state   <= S_SEG;
        end
        S_SEG: begin
            addr_r <= sh_w;
            bc_r   <= SEG;
            rd_r   <= 1'b1;
            wi     <= 6'd0;
            state  <= S_RDREQ;
        end
        S_RDREQ: if (!DDRAM_BUSY) begin
            rd_r  <= 1'b0;
            state <= S_RDDATA;
        end
        S_RDDATA: if (wi == SEG[5:0]) begin
            wptr  <= 6'd0;
            state <= S_WRSTART;
        end
        S_WRSTART: begin                   // lb_q <= lb[0]
            addr_r <= fb_w;
            bc_r   <= SEG;
            we_r   <= 1'b1;
            state  <= S_WR;
        end
        S_WR: if (wr_accept) begin
            if (wptr == SEG[5:0] - 6'd1) begin
                we_r <= 1'b0;
                sh_w <= sh_w + SEG;
                if (seg == 2'd2) begin
                    fb_row_w <= fb_row_w + 29'd480;
                    fb_w     <= fb_row_w + 29'd480;
                    if (row == 8'd159) begin
                        timer <= REPAINT;
                        state <= S_IDLE;
                    end else begin
                        row <= row + 8'd1;
                        if (sub_y == 3'd4) begin
                            sub_y   <= 3'd0;
                            dot_row <= dot_row + 5'd1;
                        end else begin
                            sub_y <= sub_y + 3'd1;
                        end
                        state <= S_ROW0;
                    end
                end else begin
                    seg   <= seg + 2'd1;
                    fb_w  <= fb_w + SEG;
                    state <= S_SEG;
                end
            end else begin
                wptr <= wptr + 6'd1;
            end
        end
        default: state <= S_IDLE;
        endcase
    end
end

assign DDRAM_ADDR     = addr_r;
assign DDRAM_BURSTCNT = bc_r;
assign DDRAM_RD       = rd_r;
assign DDRAM_WE       = we_r;
assign DDRAM_BE       = 8'hFF;
assign DDRAM_DIN      = (state == S_DLW) ? dl_wdata : lb_q;

endmodule
