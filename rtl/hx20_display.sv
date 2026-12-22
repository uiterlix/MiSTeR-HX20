// External display controller for the HX-20: text (BASIC: SCREEN 1,0) and
// graphics (SCREEN 0,1 and SCREEN 0,2).
//
// A peripheral on the high-speed serial port, device $30. The commands are
// those of Epson's "SCREEN COMMAND" document (1982). Where that document is
// brief, this module does what the HX-20's own LCD driver does for the same
// command (ROM $D850-$DFED; the document marks these commands "L.C", for
// LCD and CRT alike). The ROM routine is named at each step below.
//
// Model, as in the ROM: a virtual screen of (vw+1) x (vh+1) characters; a
// window of the physical screen's size at (wx,wy) on it; the cursor at
// (cx,cy) in the window. cont[y] = 1 means row y continues the logical
// line of row y-1 (ROM: $FF in the table behind the text buffer).
//
// Physical screen: 32 x 16 characters in cells of 8 x 12, as on the display
// controllers of the time, or 80 x 24 in cells of 6 x 8. Both are drawn 384
// lines high in the 640 x 480 picture.
//
// Characters come from the HX-20's own font, copied from the monitor ROM
// while MiSTer loads it, with the ROM's national character variants.
//
// Graphics, from Epson's Technical Manual (4.4) and BASIC Reference Manual
// (1.3, COLOR, SCREEN): 128 x 64 dots in one of two sets of four colours, or
// 128 x 96 dots in two colours. The original shows either text or graphics,
// never both, so command $93 refuses to turn on both (SCREEN 1,1: FC Error).
// In colour mode coordinates still run to 95 and N is on dot row 2N\3.
// Lines are drawn dot for dot as the ROM draws them on the LCD ($DA17), and
// dots outside the screen are left out as there ($D9B8).
// The manuals leave open, and chosen here: the screen gets the background
// colour when a graphics mode is selected; colour codes 4-7 count as 0-3; in
// two colours every code but 0 is a lit dot, as on the LCD.
module hx20_display (
    input  wire        clk,
    input  wire        reset,
    input  wire        ce_16x,      // 614.4 kHz
    input  wire        enable,
    input  wire        wide,        // 1: 80 x 24, 0: 32 x 16

    input  wire        rxd,
    output wire        txd,

    // Copy of the ROM area $F800-$FFFF as it is loaded.
    input  wire        rom_wr,
    input  wire [10:0] rom_addr,
    input  wire  [7:0] rom_data,
    input  wire        rom_ready,   // ROM complete: build the font

    // Video: counters of the 640 x 480 picture, stepping on ce_pix.
    input  wire        ce_pix,
    input  wire  [9:0] hcnt,
    input  wire  [9:0] vcnt,
    output reg         vid_area,
    output reg         vid_on,
    output reg         vid_col,     // 1: the dot has the colour vid_code
    output reg   [2:0] vid_code,    // colour set, colour in it
    output reg   [1:0] vid_gap0,    // gap between dots, in the left and the
    output reg   [1:0] vid_gap1     // right half of the step: hx20_lcd_colour
`ifdef HX20_DISPLAY_TB
    ,
    input  wire        tb_small     // 20 x 4, the LCD's size, for comparison
`endif
);
    localparam TA = 14;             // text RAM: 16384 characters

    wire [7:0] cmd_fnc, cmd_siz;
    wire [71:0] cmd_data;
    wire       cmd_valid;
    reg        cmd_done;
    reg  [7:0] resp_siz;
    wire [7:0] resp_idx;
    reg  [7:0] resp_data;

    epsp_device #(.DEVICE_ID(8'h30)) link (
        .clk(clk), .reset(reset), .ce_16x(ce_16x), .enable(enable),
        .rxd(rxd), .txd(txd),
        .cmd_valid(cmd_valid), .cmd_fnc(cmd_fnc), .cmd_siz(cmd_siz),
        .cmd_data(cmd_data), .cmd_done(cmd_done),
        .resp_siz(resp_siz), .resp_idx(resp_idx), .resp_data(resp_data)
    );
    wire [7:0] d0 = cmd_data[7:0],   d1 = cmd_data[15:8];
    wire [7:0] d2 = cmd_data[23:16], d3 = cmd_data[31:24];

    // Physical size - 1.
`ifdef HX20_DISPLAY_TB
    wire [7:0] pw = tb_small ? 8'd19 : wide ? 8'd79 : 8'd31;
    wire [7:0] ph = tb_small ? 8'd3  : wide ? 8'd23 : 8'd15;
`else
    wire [7:0] pw = wide ? 8'd79 : 8'd31;
    wire [7:0] ph = wide ? 8'd23 : 8'd15;
`endif

    // ------------------------------------------------------------ text RAM
    // Port A: commands. Port B: video.
    (* ramstyle = "M10K, no_rw_check" *) reg [7:0] text [0:(1<<TA)-1];
    reg  [TA-1:0] ta;
    reg           twe;
    reg  [7:0]    twd, tq;
    always @(posedge clk) begin
        if (twe) text[ta] <= twd;
        tq <= text[ta];
    end
    reg  [TA-1:0] vta;
    reg  [7:0]    vtq;
    always @(posedge clk) vtq <= text[vta];

    // cont[]: one bit per row.
    reg        cont [0:255];
    reg  [7:0] fa;
    reg        fwe, fwd, fq;
    always @(posedge clk) begin
        if (fwe) cont[fa] <= fwd;
        fq <= cont[fa];
    end

    // -------------------------------------------------------- graphics RAM
    // One dot per address, {row, column}. Port A: commands. Port B: video.
    (* ramstyle = "M10K, no_rw_check" *) reg [1:0] dots [0:16383];
    reg  [13:0] ga;
    reg         gwe;
    reg  [1:0]  gwd, gq;
    always @(posedge clk) begin
        if (gwe) dots[ga] <= gwd;
        gq <= dots[ga];
    end
    reg  [13:0] vga;
    reg  [1:0]  vgq;
    always @(posedge clk) vgq <= dots[vga];

    // ------------------------------------------------------------ registers
    reg        gfx;                 // graphics shown, not text
    reg        gmono;               // 128 x 96 in two colours
    reg        css;                 // colour set
    reg  [7:0] vw, vh;              // virtual screen size - 1    ($276 $277)
    reg  [7:0] wx, wy;              // window position            ($274)
    reg  [7:0] cx, cy;              // cursor in the window       ($278 $279)
    reg  [7:0] hstep, vstep;        // scroll steps               ($27A $27B)
    reg  [7:0] margin;              // cursor margin              ($27C)
    reg        list;                // list flag                  ($280 bit 0)
    reg        cur_on;              // cursor shown               ($280 bit 6)
    reg  [7:0] sx, sy;              // window as shown: follows wx, wy except
                                    // while listing (ROM $DB14-$DB36)
    reg  [2:0] charset;
    reg  [2:0] bg;                  // background colour ($93): answered, not shown
    reg  [7:0] ax, ay;              // access position, commands CD CE 95

    wire [8:0]  row_len = {1'b0, vw} + 9'd1;
    wire [7:0]  x = wx + cx, y = wy + cy;    // cursor on the virtual screen
    reg  [16:0] cells;              // (vw+1)*(vh+1)

    // Row address: row_mul = row * row_len, one clock after row is set.
    reg  [7:0]  row;
    reg  [16:0] row_mul;
    always @(posedge clk) row_mul <= row * row_len;

    // --------------------------------------------------------- cursor moves
    // The ROM's window arithmetic, one step per call.
    task scroll_up_to(input [7:0] step);            // $DC14
        wy <= (wy < step) ? 8'd0 : wy - step;
    endtask
    task scroll_down_to(input [7:0] step);          // $DC2B
        reg [9:0] s;
        begin
            s = {2'd0, wy} + {2'd0, ph} + {2'd0, step};
            wy <= (s > {2'd0, vh}) ? vh - ph : s[7:0] - ph;
        end
    endtask
    task scroll_left_to(input [7:0] step);          // $DC3F
        wx <= (wx < step) ? 8'd0 : wx - step;
    endtask
    task scroll_right_to(input [7:0] step);         // $DC4B
        reg [9:0] s;
        begin
            s = {2'd0, wx} + {2'd0, pw} + {2'd0, step};
            wx <= (s > {2'd0, vw}) ? vw - pw : s[7:0] - pw;
        end
    endtask
    task move_up;                                   // $DB9F
        if (cy != 8'd0) cy <= cy - 8'd1;
        else scroll_up_to(8'd1);
    endtask
    task move_down;                                 // $DBEF
        if (cy != ph) cy <= cy + 8'd1;
        else scroll_down_to(8'd1);
    endtask
    task move_left;                                 // $DB6C
        if (x == 8'd0) begin
            wx <= vw - pw;
            cx <= pw;
            move_up;
        end else if ((cx < margin) && (wx != 8'd0)) wx <= wx - 8'd1;
        else cx <= cx - 8'd1;
    endtask
    task move_right;                                // $DBBB
        if (x == vw) begin
            wx <= 8'd0;
            cx <= 8'd0;
            move_down;
        end else if (((pw - cx) < margin) && (wx != vw - pw)) wx <= wx + 8'd1;
        else cx <= cx + 8'd1;
    endtask

    // ------------------------------------------------------------ sequencer
    typedef enum logic [6:0] {
        S_INIT, S_INIT2, S_IDLE, S_START, S_DONE,
        // Subroutines; they return to `ret` (S_REFLOW to `ret2`).
        S_FILL, S_CLRF,
        S_MOVE, S_MOVE_R, S_MOVE_W,
        S_BOUND, S_BOUND1, S_BOUND2, S_BOUND3, S_BOUND4, S_BOUND5,
        S_REFLOW, S_REFLOW1, S_REFLOW2, S_REFLOW3, S_REFLOW4, S_REFLOW5,
        // Commands
        S_SIZE, S_SIZE1, S_SIZE2, S_SIZE3,
        S_CHAR, S_PUT, S_PUT1, S_PUT_LAST, S_CURSOR, S_TAB, S_TAB1,
        S_INS, S_INS1, S_INS2, S_INS3, S_INS_OVER, S_INS_OVER1, S_INS_OVER2, S_INS_OVER3,
        S_INS_F, S_INS_F1, S_INS_F2, S_INS_F3,
        S_DEL, S_DEL1, S_EOS, S_EOS1, S_EOS2, S_EOL,
        S_CHAR_END, S_CHAR_END1, S_READ, S_READ1, S_ACC, S_ACC1,
        S_CLEAR_F,
        // Graphics
        S_GFILL, S_DOT, S_DOT1, S_DOT2, S_DOT3,
        S_LINE, S_LINE1, S_LINE2
    } state_t;
    state_t st, ret, ret2;

    reg [TA-1:0] src, dst;          // S_MOVE
    reg [16:0]   n;                 // S_MOVE, S_FILL: characters to do
    reg          down;              // S_MOVE: from high to low addresses
    reg [TA-1:0] cur_a;             // cursor address
    reg [TA-1:0] line_a, last_a;    // logical line: first, last character
    reg [7:0]    line_s;            // logical line: first row
    reg [8:0]    line_e;            // logical line: last row + 1
    reg [8:0]    i;
    reg [7:0]    ch;
    reg [2:0]    tab;
    reg [7:0]    margin_q;          // margin while it is 1 for listing
    reg          resp_text;         // response bytes come from text RAM
    reg [TA-1:0] resp_a;
    reg [39:0]   resp_reg;
    reg          acc_wr;
    reg          size_err;

    // Graphics: the dot at gx16,gy16, and the line it is on.
    reg [15:0]   gx16, gy16;
    reg [15:0]   gdx, gdy;          // length in each direction
    reg          gsx, gsy;          // 1: that direction goes down
    reg [15:0]   gerr, gcnt;
    reg [2:0]    gcode;
    reg          gread;
    wire         ymajor = gdy > gdx;                    // $DA2F
    wire [15:0]  gmajor = ymajor ? gdy : gdx;
    wire [15:0]  gminor = ymajor ? gdx : gdy;
    wire [15:0]  gsum   = gerr + gminor;
    wire [15:0]  pt0 = {d0, d1}, pt1 = {d2, d3};          // coordinates
    wire [15:0]  pt2 = {cmd_data[39:32], cmd_data[47:40]};
    wire [15:0]  pt3 = {cmd_data[55:48], cmd_data[63:56]};
`ifdef HX20_DISPLAY_TB
    wire [7:0]   gw = tb_small ? 8'd120 : 8'd128;       // the LCD's size
    wire [7:0]   gh = tb_small ? 8'd32  : 8'd96;
`else
    wire [7:0]   gw = 8'd128;
    wire [7:0]   gh = 8'd96;
`endif
    wire         g_out = (gx16 >= {8'd0, gw}) || (gy16 >= {8'd0, gh});
    reg  [15:0]  gthird;            // 171/256 is close enough to 2/3 up to 95
    function automatic [1:0] dot_code(input [2:0] c, input mono);
        dot_code = mono ? {1'b0, |c} : c[1:0];
    endfunction

    reg wide_q, en_q;
`ifdef HX20_DISPLAY_TB
    reg small_q;
`endif

    always @(posedge clk) begin
        cmd_done  <= 1'b0;
        twe       <= 1'b0;
        fwe       <= 1'b0;
        gwe       <= 1'b0;
        resp_data <= resp_text ? tq : resp_reg[{resp_idx[2:0], 3'b000} +: 8];

        case (st)
        // ---------------------------------------- power-on and command $85
        S_INIT: begin
            vw <= pw; vh <= ph;
            wx <= 8'd0; wy <= 8'd0; cx <= 8'd0; cy <= 8'd0;
            hstep <= 8'd1; vstep <= 8'd1; margin <= 8'd0;
            list <= 1'b0; cur_on <= 1'b1;
            ax <= 8'd0; ay <= 8'd0;
            sx <= 8'd0; sy <= 8'd0;
            size_err <= 1'b0;
            gfx <= 1'b0; gmono <= 1'b0; css <= 1'b0;
            st  <= S_SIZE1;
            ret2 <= S_INIT2;
        end
        S_INIT2: st <= S_IDLE;

        S_IDLE: if (cmd_valid) begin
            st <= S_START;
            resp_siz  <= 8'd0;
            resp_reg  <= 40'd0;
            resp_text <= 1'b0;
        end

        S_START: begin
            st <= S_DONE;
            case (cmd_fnc)
                8'h84: resp_reg[7:0] <= (d0 == 8'h30) ? 8'h00 : 8'hFF;
                8'h85: begin                        // initialise
                    vw <= pw; vh <= ph;
                    hstep <= 8'd1; vstep <= 8'd1; margin <= 8'd0;
                    list <= 1'b0; cur_on <= 1'b1;
                    ax <= 8'd0; ay <= 8'd0;
                    gfx <= 1'b0; gmono <= 1'b0; css <= 1'b0;
                    st <= S_SIZE1;
                    ret2 <= S_DONE;
                end
                8'h86: begin                        // device, top address, size
                    resp_siz <= 8'd4;
                    resp_reg <= {8'hFF, 8'h3F, 8'h00, 8'h00, 8'h30};
                end
                8'h87: st <= S_SIZE;
                8'h88: begin resp_siz <= 8'd1; resp_reg[15:0] <= {vh, vw}; end
                8'h89: begin resp_siz <= 8'd1; resp_reg[15:0] <= {ph, pw}; end
                8'h8A: begin resp_siz <= 8'd1; resp_reg[15:0] <= {wy, wx}; end
                8'h8C: begin resp_siz <= 8'd1; resp_reg[15:0] <= {y, x}; end
                8'h8D: resp_reg[7:0] <= margin;
                8'h8E: begin resp_siz <= 8'd1; resp_reg[15:0] <= {vstep, hstep}; end
                8'h91: begin st <= S_BOUND; ret <= S_CHAR_END1; end
                8'h92, 8'h98: begin
                    ch <= d0;
                    st <= S_CHAR;
                end
                8'h93:                              // display mode
                    if (d0 > 8'd1 || d1 > 8'd2 || d2 > 8'd7 || (d0 != 8'd0 && d1 != 8'd0))
                        resp_reg[7:0] <= 8'hFF;
                    else begin
                        bg <= d2[2:0];
                        if (d0 != 8'd0) gfx <= 1'b0;
                        if (d1 != 8'd0) begin
                            gfx   <= 1'b1;
                            gmono <= d1[1];
                            gwd   <= dot_code(d2[2:0], d1[1]);
                            i     <= 9'd0;
                            st    <= S_GFILL;
                        end
                    end
                8'h94: begin resp_siz <= 8'd1; resp_reg[15:0] <= {cy, cx}; end
                8'h95: begin acc_wr <= 1'b0; st <= S_ACC; end
                8'h97: begin row <= d1; st <= S_READ; end
                8'hC0: begin                        // window position, $D948
                    wx <= (d0 > vw - pw) ? vw - pw : d0;
                    wy <= (d1 > vh - ph) ? vh - ph : d1;
                end
                8'hC2: begin : set_cursor           // $D8CE
                    reg [7:0] tx, ty;
                    tx = (d0 > vw) ? vw : d0;
                    ty = (d1 > vh) ? vh : d1;
                    if (tx >= wx && (tx - wx) <= pw && ty >= wy && (ty - wy) <= ph) begin
                        cx <= tx - wx;
                        cy <= ty - wy;
                    end else begin
                        if ((vw - tx) >= pw) begin wx <= tx; cx <= 8'd0; end
                        else begin wx <= vw - pw; cx <= pw - (vw - tx); end
                        if ((vh - ty) >= ph) begin wy <= ty; cy <= 8'd0; end
                        else begin wy <= vh - ph; cy <= ph - (vh - ty); end
                    end
                end
                8'hC3: margin <= d0;
                8'hC4: begin hstep <= d0; vstep <= d1; end
                8'hC5: begin list <= 1'b1; wx <= 8'd0; end      // $DAA0
                8'hC6: list <= 1'b0;
                8'hC9: begin fa <= d0; fwd <= 1'b0; fwe <= 1'b1; end
                8'h8F: begin
                    gx16 <= pt0; gy16 <= pt1; gread <= 1'b1;
                    st <= S_DOT; ret <= S_DONE;
                end
                8'hC7: begin
                    gx16 <= pt0; gy16 <= pt1; gread <= 1'b0;
                    gcode <= cmd_data[34:32];
                    st <= S_DOT; ret <= S_DONE;
                end
                8'hC8: begin                        // $DA17
                    gx16 <= pt0; gy16 <= pt1; gread <= 1'b0;
                    gdx  <= pt2 - pt0; gdy <= pt3 - pt1;
                    gcode <= cmd_data[66:64];
                    st <= S_LINE;
                end
                8'hCA: begin
                    gwd <= dot_code(d0[2:0], gmono);
                    i   <= 9'd0;
                    st  <= S_GFILL;
                end
                8'hCB: ;                            // scroll speed: a delay in the ROM's
                                                    // LCD driver, no effect here
                8'hCC: begin
                    cx <= (d0 > pw) ? pw : d0;
                    cy <= (d1 > ph) ? ph : d1;
                end
                8'hCD: begin acc_wr <= 1'b1; st <= S_ACC; end
                8'hCE: begin
                    ax <= (d0 > pw) ? pw : d0;
                    ay <= (d1 > ph) ? ph : d1;
                end
                8'hCF: css <= d0[0];
                8'hD0: cur_on <= ~d0[0];
                8'hD1: ;                            // user character: font builder
                8'hD4: charset <= d0[2:0];
                default: resp_reg[7:0] <= 8'hFF;
            endcase
        end

        S_DONE: begin
            cmd_done <= 1'b1;
            // The ROM redraws after these; $92 and $98 are in S_CHAR_END.
            if (cmd_fnc == 8'h85 || cmd_fnc == 8'h87 || cmd_fnc == 8'hC0 ||
                cmd_fnc == 8'hC2 || cmd_fnc == 8'hC5) begin
                sx <= wx;
                sy <= wy;
            end
            st <= S_IDLE;
        end

        // ------------------------------------------------------ subroutines
        // Spaces to ta, ta+1, ... (n characters).
        S_FILL: begin
            if (twe) ta <= ta + 1'd1;
            if (n == 17'd0) st <= ret;
            else begin
                twe <= 1'b1;
                twd <= 8'h20;
                n   <= n - 17'd1;
            end
        end
        // cont[fa...vh] = 0; fa and i set to the first row.
        S_CLRF: begin
            fa <= i[7:0];
            fwd <= 1'b0;
            if (i > {1'b0, vh}) st <= ret;
            else begin fwe <= 1'b1; i <= i + 9'd1; end
        end
        // Copy n characters from src to dst.
        S_MOVE: begin
            ta <= src;
            st <= (n == 17'd0) ? ret : S_MOVE_R;
        end
        S_MOVE_R: st <= S_MOVE_W;               // tq valid in the next clock
        S_MOVE_W: begin
            ta  <= dst;
            twd <= tq;
            twe <= 1'b1;
            src <= down ? src - 1'd1 : src + 1'd1;
            dst <= down ? dst - 1'd1 : dst + 1'd1;
            n   <= n - 17'd1;
            st  <= S_MOVE;
        end
        // Bounds of the cursor's logical line and the cursor address, $DE58.
        S_BOUND: begin line_s <= y; fa <= y; st <= S_BOUND1; end
        S_BOUND1: st <= S_BOUND2;
        S_BOUND2: if (fq && line_s != 8'd0) begin
                line_s <= line_s - 8'd1;
                fa     <= line_s - 8'd1;
                st     <= S_BOUND1;
            end else begin
                line_e <= {1'b0, line_s} + 9'd1;
                fa     <= line_s + 8'd1;
                row    <= line_s;
                st     <= S_BOUND3;
            end
        S_BOUND3: st <= S_BOUND4;
        S_BOUND4: begin
            line_a <= row_mul[TA-1:0];          // row = line_s, set long ago
            if (line_e <= {1'b0, vh} && fq) begin
                line_e <= line_e + 9'd1;
                fa     <= line_e[7:0] + 8'd1;
                st     <= S_BOUND3;
            end else begin
                row <= line_e[7:0] - 8'd1;
                i   <= 9'd0;
                st  <= S_BOUND5;
            end
        end
        S_BOUND5: begin
            i <= i + 9'd1;
            if (i == 9'd1) begin last_a <= row_mul[TA-1:0] + vw; row <= y; end
            if (i == 9'd3) begin cur_a  <= row_mul[TA-1:0] + x;  st <= ret; end
        end
        // Scroll the virtual screen up by one row, $DDC6.
        S_REFLOW: begin
            src <= row_len; dst <= '0; down <= 1'b0;
            n   <= cells - row_len;
            st  <= S_MOVE; ret <= S_REFLOW1;
        end
        S_REFLOW1: begin
            ta <= dst; n <= {8'd0, row_len};
            st <= S_FILL; ret <= S_REFLOW2;
        end
        S_REFLOW2: begin                        // cont[0] = 0
            fa <= 8'd0; fwd <= 1'b0; fwe <= 1'b1;
            i  <= 9'd1;
            st <= S_REFLOW3;
        end
        S_REFLOW3: begin                        // cont[i] = cont[i+1]
            fa <= i[7:0] + 8'd1;
            st <= (i > {1'b0, vh}) ? ret2 : S_REFLOW4;
        end
        S_REFLOW4: st <= S_REFLOW5;
        S_REFLOW5: begin
            fa  <= i[7:0];
            fwd <= (i == {1'b0, vh}) ? 1'b0 : fq;
            fwe <= 1'b1;
            i   <= i + 9'd1;
            st  <= S_REFLOW3;
        end

        // ------------------------------------ $87 virtual screen size, $D875
        S_SIZE: begin
            // The ROM raises a size below the physical one to it.
            row   <= (d1 < ph) ? ph : d1;
            i     <= 9'd0;
            dst   <= {{(TA-8){1'b0}}, (d0 < pw) ? pw : d0};
            st    <= S_SIZE3;
            cells <= ({9'd0, (d0 < pw) ? pw : d0} + 17'd1) * ({9'd0, (d1 < ph) ? ph : d1} + 17'd1);
        end
        S_SIZE3: if (cells > (17'd1 << TA)) begin
                resp_reg[7:0] <= 8'hFF;         // more than the text RAM holds
                row <= vh;
                st  <= S_SIZE2;                 // restore cells
                size_err <= 1'b1;
            end else begin
                vw <= dst[7:0];
                vh <= row;
                st <= S_SIZE1;
                ret2 <= S_DONE;
            end
        S_SIZE1: begin                          // clear all
            list <= 1'b0; cur_on <= 1'b1;       // flags = $D0 at $D89F
            wx <= 8'd0; wy <= 8'd0; cx <= 8'd0; cy <= 8'd0;
            cells <= ({9'd0, vw} + 17'd1) * ({9'd0, vh} + 17'd1);
            st <= S_SIZE2;
        end
        S_SIZE2: if (size_err) begin
                size_err <= 1'b0;
                cells <= ({9'd0, vw} + 17'd1) * ({9'd0, vh} + 17'd1);
                st <= S_DONE;
            end else begin
                ta <= '0; n <= cells;
                i  <= 9'd0;
                st <= S_FILL; ret <= S_CLEAR_F;
            end
        S_CLEAR_F: begin st <= S_CLRF; ret <= ret2; end

        // --------------------------------- $92 $98 write a character, $DAF1
        S_CHAR: begin
            margin_q <= margin;
            if (list) margin <= 8'd1;
            row  <= y;
            st   <= S_CHAR_END;
            ret2 <= S_CHAR_END;
            case (ch)                           // table at $DFAF
                8'h09: begin tab <= x[2:0]; st <= S_TAB; end
                8'h1E, 8'h1D, 8'h1C, 8'h1F: st <= S_CURSOR;
                8'h10: scroll_up_to(vstep);
                8'h11: scroll_down_to(vstep);
                8'h13: begin cx <= {1'b0, pw[7:1]}; scroll_left_to(hstep); end
                8'h04: begin cx <= {1'b0, pw[7:1]}; scroll_right_to(hstep); end
                8'h01: begin wx <= 8'd0; cx <= 8'd0; end
                8'h06: begin wx <= vw - pw; cx <= pw; end
                8'h12: begin st <= S_BOUND; ret <= S_INS; end
                8'h0B: begin wx <= 8'd0; wy <= 8'd0; cx <= 8'd0; cy <= 8'd0; end
                8'h0C: begin
                    wx <= 8'd0; wy <= 8'd0; cx <= 8'd0; cy <= 8'd0;
                    st <= S_EOS;
                end
                8'h1A: st <= S_EOS;
                8'h05: begin st <= S_BOUND; ret <= S_EOL; end
                8'h08: begin st <= S_BOUND; ret <= S_DEL; end
                8'h0D: begin                    // $DD93
                    wx <= 8'd0; cx <= 8'd0;
                    if (y != vh) begin fa <= y + 8'd1; fwd <= 1'b0; fwe <= 1'b1; end
                end
                8'h0A: if (y == vh) st <= S_REFLOW;     // $DDA9
                       else move_down;
                // $DE8A; not reached while listing in a moved window, $DB14
                8'h16: if (!list || wx == 8'd0) cur_on <= 1'b1;
                8'h17: if (!list || wx == 8'd0) cur_on <= 1'b0;
                default: if (ch >= 8'h20) st <= S_PUT;
            endcase
        end
        S_CURSOR: begin                           // after margin is set
            case (ch)
                8'h1E: move_up;
                8'h1D: move_left;
                8'h1C: move_right;
                default: move_down;
            endcase
            st <= S_CHAR_END;
        end

        S_TAB: begin                            // $DB53
            move_right;
            tab <= tab + 3'd1;
            if (tab == 3'd7) st <= S_TAB1;
        end
        S_TAB1: begin
            if (x < 8'd8) cx <= 8'd0;
            st <= S_CHAR_END;
        end

        S_PUT: st <= S_PUT1;                    // $DD60; row_mul settles
        S_PUT1: begin
            ta  <= row_mul[TA-1:0] + x;
            twd <= ch;
            twe <= 1'b1;
            ch  <= 8'h1C;                       // then the cursor goes right
            st  <= S_CURSOR;
            if (x == vw) begin
                if (y == vh) begin st <= S_REFLOW; ret2 <= S_PUT_LAST; end
                else begin fa <= y + 8'd1; fwd <= 1'b1; fwe <= 1'b1; end
            end
        end

        S_PUT_LAST: begin                       // $DD7B: scrolled up first
            fa <= vh; fwd <= 1'b1; fwe <= 1'b1;
            st <= S_CURSOR;
        end

        // Insert a space at the cursor, $DCFD.
        S_INS:  begin ta <= last_a; st <= S_INS1; end
        S_INS1: st <= S_INS2;
        S_INS2: if (tq != 8'h20 || cur_a == last_a) st <= S_INS_OVER;
            else begin
                src <= last_a - 1'd1; dst <= last_a; down <= 1'b1;
                n   <= {{(17-TA){1'b0}}, last_a - cur_a};
                st  <= S_MOVE; ret <= S_INS3;
            end
        S_INS3: begin ta <= cur_a; n <= 17'd1; st <= S_FILL; ret <= S_CHAR_END; end
        S_INS_OVER: if (line_e > {1'b0, vh}) begin      // $DD25
                st <= S_REFLOW; ret2 <= S_INS_OVER1;
            end else begin                      // $DDF6: open a row below
                src  <= cells[TA-1:0] - 1'd1 - row_len;
                dst  <= cells[TA-1:0] - 1'd1;
                down <= 1'b1;
                n    <= cells - 17'd1 - row_len - {{(17-TA){1'b0}}, last_a};
                st   <= S_MOVE; ret <= S_INS_F;
            end
        S_INS_OVER1: begin move_left; st <= S_INS_OVER2; end
        S_INS_OVER2: begin                      // $DD88 ends in $DBBB
            fa <= vh; fwd <= 1'b1; fwe <= 1'b1;
            move_right;
            st <= S_INS_OVER3;
        end
        S_INS_OVER3: begin move_up; st <= S_BOUND; ret <= S_INS; end
        S_INS_F: begin
            ta <= last_a + 1'd1; n <= {8'd0, row_len};
            i  <= {1'b0, vh};
            st <= S_FILL; ret <= S_INS_F1;
        end
        S_INS_F1: begin                         // cont[i] = cont[i-1]
            fa <= i[7:0] - 8'd1;
            if (i == line_e) begin
                fa <= i[7:0]; fwd <= 1'b1; fwe <= 1'b1;
                st <= S_BOUND; ret <= S_INS;
            end else st <= S_INS_F2;
        end
        S_INS_F2: st <= S_INS_F3;
        S_INS_F3: begin
            fa <= i[7:0]; fwd <= fq; fwe <= 1'b1;
            i  <= i - 9'd1;
            st <= S_INS_F1;
        end

        // Delete the character before the cursor, $DD36.
        S_DEL: begin
            dst <= (cur_a == line_a) ? cur_a : cur_a - 1'd1;
            src <= (cur_a == line_a) ? cur_a + 1'd1 : cur_a;
            n   <= {{(17-TA){1'b0}}, last_a - ((cur_a == line_a) ? cur_a : cur_a - 1'd1)};
            down <= 1'b0;
            if (cur_a != line_a) move_left;
            st  <= S_MOVE; ret <= S_DEL1;
        end
        S_DEL1: begin ta <= last_a; n <= 17'd1; st <= S_FILL; ret <= S_CHAR_END; end

        // Erase to the end of the screen, $DCC9.
        S_EOS: begin row <= y; i <= 9'd0; st <= S_EOS1; end
        S_EOS1: begin
            i <= i + 9'd1;
            if (i == 9'd1) begin
                ta <= row_mul[TA-1:0] + x;
                n  <= cells - row_mul - {9'd0, x};
                st <= S_FILL; ret <= S_EOS2;
            end
        end
        S_EOS2: begin i <= {1'b0, y} + 9'd1; st <= S_CLRF; ret <= S_CHAR_END; end

        // Erase to the end of the logical line, $DCE3.
        S_EOL: begin
            ta <= cur_a; n <= {{(17-TA){1'b0}}, last_a - cur_a} + 17'd1;
            st <= S_FILL; ret <= S_CHAR_END;
        end

        // Shown window and response.
        S_CHAR_END: begin
            margin <= margin_q;
            if (!list || wx == 8'd0) begin sx <= wx; sy <= wy; end
            else if (wx == 8'd1)     begin sx <= 8'd0; sy <= wy; end
            if (cmd_fnc == 8'h98) begin st <= S_BOUND; ret <= S_CHAR_END1; end
            else begin
                resp_siz <= 8'd1;
                resp_reg[15:0] <= {y, x};
                st <= S_DONE;
            end
        end
        S_CHAR_END1: begin
            resp_siz <= 8'd3;
            resp_reg[31:0] <= (cmd_fnc == 8'h98) ?
                {line_e[7:0] - 8'd1, line_s, y, x} :            // $DAE4
                {line_e[7:0] - 8'd1, vw, line_s, 8'd0};         // $DAB3
            st <= S_DONE;
        end

        // $97 read characters, $DAC7. The ROM's own sender passes the count
        // in one byte (SIZ = 2), Epson's text has two (SIZ = 3).
        S_READ: st <= S_READ1;
        S_READ1: begin
            resp_a    <= row_mul[TA-1:0] + d0;
            resp_text <= 1'b1;
            resp_siz  <= ((cmd_siz == 8'd3) ? d3 : d2) - 8'd1;
            st        <= S_DONE;
        end

        // $CD, $95: character at the access position of the physical screen.
        S_ACC: begin row <= wy + ay; i <= 9'd0; st <= S_ACC1; end
        S_ACC1: begin
            i <= i + 9'd1;
            if (i == 9'd1) begin
                ta <= row_mul[TA-1:0] + wx + ax;
                twd <= d0;
                twe <= acc_wr && (d0 >= 8'h20);
            end
            if (i == 9'd4) begin
                resp_siz <= 8'd1;
                resp_reg[15:0] <= {5'd0, bg, tq};
                st <= S_DONE;
            end
        end

        // ---------------------------------------------------------- graphics
        // Every dot to gwd.
        S_GFILL: begin
            i  <= 9'd1;
            ga <= (i == 9'd0) ? 14'd0 : ga + 14'd1;
            gwe <= 1'b1;
            if (i != 9'd0 && (&ga)) begin gwe <= 1'b0; st <= S_DONE; end
        end
        // Set or read the dot at gx16,gy16.
        S_DOT: begin
            gthird <= gy16[6:0] * 9'd171;
            if (g_out) begin
                if (gread) resp_reg[7:0] <= 8'hFF;
                st <= ret;
            end else st <= S_DOT1;
        end
        S_DOT1: begin
            ga  <= {gmono ? gy16[6:0] : gthird[14:8], gx16[6:0]};
            gwd <= dot_code(gcode, gmono);
            gwe <= !gread;
            st  <= gread ? S_DOT2 : ret;
        end
        S_DOT2: st <= S_DOT3;                   // gq valid in the next clock
        S_DOT3: begin resp_reg[1:0] <= gq; st <= ret; end
        // The ROM's line, $D9FE and $DA17: 16-bit arithmetic all through.
        S_LINE: begin
            gsx <= gdx[15]; if (gdx[15]) gdx <= -gdx;
            gsy <= gdy[15]; if (gdy[15]) gdy <= -gdy;
            st  <= S_LINE1;
        end
        S_LINE1: begin
            gerr <= {1'b0, gmajor[15:1]};
            gcnt <= 16'd0;
            st   <= S_DOT; ret <= S_LINE2;
        end
        S_LINE2: begin                          // a dot is done; the next
            gcnt <= gcnt + 16'd1;
            gerr <= (gsum >= gmajor) ? gsum - gmajor : gsum;
            if (ymajor || gsum >= gmajor) gy16 <= gsy ? gy16 - 16'd1 : gy16 + 16'd1;
            if (!ymajor || gsum >= gmajor) gx16 <= gsx ? gx16 - 16'd1 : gx16 + 16'd1;
            st <= (gcnt == gmajor) ? S_DONE : S_DOT;
        end

        default: st <= S_INIT;
        endcase

        // While idle the RAM port serves the response of $97.
        if (st == S_IDLE && resp_text) ta <= resp_a + resp_idx;

        wide_q <= wide;
        en_q   <= enable;
`ifdef HX20_DISPLAY_TB
        small_q <= tb_small;
        if (tb_small != small_q) st <= S_INIT;
`endif
        // A cold start: reset, plugged in, or another screen fitted.
        if (reset || !enable || !en_q || (wide != wide_q)) begin
            st        <= S_INIT;
            resp_text <= 1'b0;
            twe       <= 1'b0;
            fwe       <= 1'b0;
            gwe       <= 1'b0;
            charset   <= 3'd7;
            bg        <= 3'd0;
        end
    end

    // ----------------------------------------------------------------- font
    // font[{char, column}]: bit 0 is the top dot. Built from the ROM tables
    // the way the ROM's glyph lookup at $FA6F reads them:
    //   $20-$7F  $FB68 + 5*(c-$20), five columns
    //   $80-$9F  $FD48 + 6*(c-$80), six columns
    //   national variants: pointer table $FAEE[charset] -> pairs of
    //   character and offset into $FE08, ended by 0; the pairs start two
    //   bytes after the address in the table
    //   $E0-$FF  user-defined, set by command $D1 (Epson: six bytes)
    (* ramstyle = "M10K, no_rw_check" *) reg [7:0] rom [0:2047];
    reg  [10:0] ra;
    reg  [7:0]  rq;
    always @(posedge clk) begin
        if (rom_wr) rom[rom_addr] <= rom_data;
        rq <= rom[ra];
    end
    (* ramstyle = "M10K, no_rw_check" *) reg [7:0] font [0:2047];
    reg  [10:0] fwa;
    reg         fnt_we;
    reg  [7:0]  fnt_wd;
    reg  [10:0] vfa;
    reg  [7:0]  vfq;
    always @(posedge clk) begin
        if (fnt_we) font[fwa] <= fnt_wd;
        vfq <= font[vfa];
    end

    localparam [10:0] R_TABLE = 11'h2EE, R_ASCII = 11'h368,
                      R_GRAPH = 11'h548, R_NATIONAL = 11'h608;
    typedef enum logic [3:0] {
        F_IDLE, F_CLEAR, F_COPY, F_COPY1, F_COPY2,
        F_PTR, F_PTR1, F_PTR2, F_PTR3, F_PAIR, F_PAIR1, F_PAIR2, F_PAIR3, F_USER
    } fstate_t;
    fstate_t    fs;
    reg  [2:0]  built_for;
    reg         built;
    reg  [10:0] fsrc, pair;
    reg  [7:0]  fch, fend;
    reg  [2:0]  fcol, fcols;
    reg         national;
    always @(posedge clk) begin
        fnt_we <= 1'b0;
        if (!rom_ready) begin
            built <= 1'b0;
            fs    <= F_IDLE;
            fwa   <= 11'd0;
        end else case (fs)
            F_IDLE: begin
                fwa <= 11'd0;
                fch <= 8'h20; fend <= 8'h7F; fcol <= 3'd0; fcols <= 3'd5;
                fsrc <= R_ASCII; national <= 1'b0;
                if (!built) fs <= F_CLEAR;
                else if (built_for != charset) begin built_for <= charset; fs <= F_COPY; end
                else if (cmd_valid && cmd_fnc == 8'hD1 && cmd_siz == 8'd6) begin
                    fcol <= 3'd0;
                    fs   <= F_USER;
                end
            end
            F_CLEAR: begin
                fnt_we <= 1'b1; fnt_wd <= 8'd0;
                if (fnt_we) fwa <= fwa + 11'd1;
                if (fwa == 11'h7FF) begin
                    built <= 1'b1; built_for <= charset;
                    fnt_we <= 1'b0;
                    fs <= F_COPY;
                end
            end
            // Characters fch..fend, fcols columns each, from fsrc on.
            F_COPY:  begin ra <= fsrc; fs <= F_COPY1; end
            F_COPY1: fs <= F_COPY2;
            F_COPY2: begin
                fwa <= {fch, fcol}; fnt_wd <= rq; fnt_we <= 1'b1;
                fsrc <= fsrc + 11'd1;
                fcol <= fcol + 3'd1;
                fs   <= F_COPY;
                if (fcol + 3'd1 == fcols) begin
                    fcol <= 3'd0;
                    fch  <= fch + 8'd1;
                    if (fch == fend) begin
                        if (national) fs <= F_PAIR;
                        else if (fend == 8'h7F) begin
                            fch <= 8'h80; fend <= 8'h9F; fcols <= 3'd6;
                            fsrc <= R_GRAPH;
                        end else fs <= F_PTR;
                    end
                end
            end
            F_PTR:  begin ra <= R_TABLE + {7'd0, charset, 1'b1}; fs <= F_PTR1; end
            F_PTR1: fs <= F_PTR2;
            F_PTR2: begin pair[7:0] <= rq; ra <= ra - 11'd1; fs <= F_PTR3; end
            F_PTR3: fs <= F_PAIR3;
            F_PAIR3: begin pair <= {rq[2:0], pair[7:0]} + 11'd2; fs <= F_PAIR; end
            F_PAIR: begin ra <= pair; fcol <= 3'd0; fs <= F_PAIR1; end
            F_PAIR1: begin ra <= pair + 11'd1; fs <= F_PAIR2; end
            F_PAIR2: begin                      // rq: character, then offset
                fcol <= 3'd1;
                if (fcol == 3'd0) begin
                    fch <= rq; fend <= rq;
                    if (rq == 8'd0) fs <= F_IDLE;
                end else begin
                    fsrc <= R_NATIONAL + {3'd0, rq};
                    pair <= pair + 11'd2;
                    fcols <= 3'd5; fcol <= 3'd0; national <= 1'b1;
                    fs   <= F_COPY;
                end
            end
            F_USER: begin
                fwa    <= {d0, fcol};
                fnt_wd <= cmd_data[{1'b0, fcol + 3'd1, 3'b000} +: 8];
                fnt_we <= (d0 >= 8'hE0);
                fcol   <= fcol + 3'd1;
                if (fcol == 3'd5) fs <= F_IDLE;
            end
            default: fs <= F_IDLE;
        endcase
    end

    // ---------------------------------------------------------------- video
    // 384 lines from line 84. 32 x 16: dots of 2 x 2, a 6 x 8 character at
    // (1,2) in its 8 x 12 cell. 80 x 24: dots of 1 x 2. A border of 4 pixels
    // in the background colour keeps the text off the edge.
    localparam [9:0] VY0 = 10'd84, VY1 = 10'd468;
    // Graphics: 512 x 384 at either size, dots of 4 x 6 (colour) or 4 x 4.
    wire [9:0] vx0 = (wide && !gfx) ? 10'd80 : 10'd64;
    wire [9:0] vx1 = (wide && !gfx) ? 10'd560 : 10'd576;
    wire       in_y = (vcnt >= VY0) && (vcnt < VY1);
    wire       in_x = (hcnt >= vx0) && (hcnt < vx1);
    wire       in_area = (hcnt >= vx0 - 10'd4) && (hcnt < vx1 + 10'd4) &&
                         (vcnt >= VY0 - 10'd4) && (vcnt < VY1 + 10'd4);

    reg  [3:0]    dx, dy;           // dot in the cell
    reg           px, py;           // half dot
    reg  [6:0]    col;
    reg  [4:0]    vrow;
    reg  [TA-1:0] line_base;        // first character of the text row
    wire [3:0]    dx_last = wide ? 4'd5 : 4'd7;
    wire [3:0]    dy_last = wide ? 4'd7 : 4'd11;
    reg  [16:0]   vmul;

    reg  [6:0]    grow;             // graphics: dot row, line in it
    reg  [2:0]    gline;
    wire [9:0]    ghx = hcnt - 10'd64;
    reg  [1:0]    gc2;
    reg           px1, px2, py1, py2, gg1, gg2;

    // Stage 1: character address. Stage 2: font address. Stage 3: dot.
    reg  [3:0]  dx1, dx2, dy1, dy2;
    reg         a1, a2, t1, t2, c1, c2;     // area, text, cursor
    wire [3:0]  gx = wide ? dx1 : dx1 - 4'd1;       // column in the glyph
    wire [3:0]  gy = wide ? dy2 : dy2 - 4'd2;       // row in the glyph
    reg         gx_ok;
    always @(posedge clk) begin
        vmul <= ({3'd0, vrow} + sy) * row_len;
        if (ce_pix) begin
            if (hcnt == 10'd799) begin
                if (!in_y) begin
                    // Line 84 follows with everything at its first row.
                    dy <= 4'd0; py <= 1'b0; vrow <= 5'd0;
                    grow <= 7'd0; gline <= 3'd0;
                end else begin
                    gline <= gline + 3'd1;
                    if (gline == (gmono ? 3'd3 : 3'd5)) begin
                        gline <= 3'd0; grow <= grow + 7'd1;
                    end
                    py <= ~py;
                    if (py) begin
                        dy <= dy + 4'd1;
                        if (dy == dy_last) begin dy <= 4'd0; vrow <= vrow + 5'd1; end
                    end
                end
            end
            if (!in_x) begin
                dx <= 4'd0; px <= 1'b0; col <= 7'd0;
                line_base <= vmul[TA-1:0] + sx;
            end else begin
                px <= ~px;
                if (px || wide) begin
                    dx <= dx + 4'd1;
                    if (dx == dx_last) begin dx <= 4'd0; col <= col + 7'd1; end
                end
            end

            vta <= line_base + col;
            a1  <= in_area;
            t1  <= in_x && in_y;
            dx1 <= dx; dy1 <= dy;
            c1  <= cur_on && ({1'b0, col} + sx == x) && ({3'd0, vrow} + sy == y);

            vfa   <= {vtq, gx[2:0]};
            gx_ok <= (gx < 4'd6);
            a2    <= a1; t2 <= t1; dx2 <= dx1; dy2 <= dy1; c2 <= c1;

            // Graphics in step with it: address, dot, output. The border has the
            // colour of code 0, as the original's video chip (MC6847) does.
            vga <= {grow, ghx[8:2]};
            gg1 <= (ghx[1:0] == 2'd3) || (gline == 3'd3);
            gg2 <= gg1;
            px1 <= px; px2 <= px1; py1 <= py; py2 <= py1;
            vid_gap0 <= gfx ? {2{gg2}} : {1'b0, py2};
            vid_gap1 <= gfx ? {2{gg2}} : wide ? 2'b01 : {px2, py2};
            gc2 <= t1 ? vgq : 2'd0;
            vid_col  <= gfx && !gmono;
            vid_code <= {css, gc2};

            vid_area <= a2;
            // The cursor is an underline: the ROM sets dot 7 of columns 0-4.
            vid_on   <= gfx ? gc2[0] : t2 && gx_ok && (gy < 4'd8) &&
                        (vfq[gy[2:0]] || (c2 && gy == 4'd7 && dx2 != (wide ? 4'd5 : 4'd6)));
        end
    end
endmodule
