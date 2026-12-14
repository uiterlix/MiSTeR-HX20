// Battery-backed RAM file.
//
// The HX-20 keeps its RAM, the RTC's registers and RAM and the master CPU's
// internal RAM alive with a battery. This keeps them in an image on SD
// drive 0, laid out like the master's address space from $0000:
//   $0000-$003F  unused (I/O registers, not stored; written as read)
//   $0040-$004D  RTC registers
//   $004E-$007F  RTC RAM
//   $0080-$00FF  master internal RAM
//   $0100-$3FFF  main RAM
//   $4000-$7FFF  expansion unit RAM (32 KB image only)
// A 32 KB image (64 blocks) holds all of it; a 16 KB one (32 blocks, the
// earlier format) only up to $3FFF, so a program in expansion RAM is not
// kept: make a new 32 KB file for the expansion. A new all-zero file is a
// flat battery: the ROM cold-starts.
//
// When the image is mounted the CPUs are held while its blocks are read
// into the machine; then they restart and the ROM finds its RAM intact.
// Master writes to $0040-$7FFF mark their 512-byte block dirty; about once
// a second the dirty blocks are written back (not for a read-only image).
// While a cassette motor runs (`defer`) nothing is written back: the
// write-back shares the SD interface with the tape decks, and a slow write
// on the card delays their block reads until playback stalls and the
// HX-20 sees a corrupted pulse (IO Error on LOAD). The blocks stay dirty
// and are written when the motor stops.
module hx20_backup #(
    parameter integer FLUSH_CLKS = 50_000_000   // write-back period
) (
    input  wire        clk,
    input  wire        reset,

    input  wire        img_mounted,
    input  wire        img_readonly,
    input  wire [63:0] img_size,
    output reg  [31:0] sd_lba,
    output reg         sd_rd,
    output reg         sd_wr,
    input  wire        sd_ack,
    input  wire [8:0]  sd_buff_addr,
    input  wire [7:0]  sd_buff_dout,
    output wire [7:0]  sd_buff_din,
    input  wire        sd_buff_wr,

    input  wire [15:0] cpu_addr,     // master bus: writes mark blocks dirty
    input  wire        cpu_rw,
    input  wire        defer,        // hold write-back (cassette motor on)

    output wire        hold,         // hold the CPUs while the image loads
    output wire        active,       // an image is in use

    output reg  [14:0] bk_addr,      // to the memory (hx20_memory_shared)
    output reg         bk_we,
    output reg  [7:0]  bk_wdata,
    input  wire [7:0]  bk_rdata      // valid three clocks after bk_addr
);
    localparam [3:0] S_IDLE      = 4'd0,
                     S_LOAD_REQ  = 4'd1,
                     S_LOAD_XFER = 4'd2,
                     S_WAIT      = 4'd3,
                     S_COPY      = 4'd4,
                     S_SAVE_REQ  = 4'd5,
                     S_SAVE_XFER = 4'd6;

    reg  [3:0]  state = S_IDLE;
    reg         mounted = 1'b0;
    reg         ro = 1'b0;
    reg         loading = 1'b0;
    reg  [5:0]  blk = 6'd0;
    reg  [5:0]  last_blk = 6'd31;    // 31 for a 16 KB image, 63 for 32 KB
    reg  [63:0] dirty = 64'd0;
    reg  [25:0] flush_ctr = 26'd0;
    reg  [9:0]  copy_ctr = 10'd0;    // 512 bytes + 4 clocks to the data
    reg         img_mounted_d = 1'b0;

    assign hold   = loading;
    assign active = mounted;

    // One-block buffer for write-back (filled from the machine, read by HPS).
    reg  [7:0] buff [0:511];
    reg  [7:0] buff_q;
    always @(posedge clk) buff_q <= buff[sd_buff_addr];
    assign sd_buff_din = buff_q;

    // Lowest dirty block.
    reg  [5:0] next_dirty;
    integer i;
    always @(*) begin
        next_dirty = 6'd0;
        for (i = 63; i >= 0; i = i - 1)
            if (dirty[i]) next_dirty = i[5:0];
    end

    // Only blocks the image holds (writes to unfitted RAM change nothing).
    wire cpu_wr_backed = !cpu_rw && (cpu_addr >= 16'h0040) && !cpu_addr[15] &&
                         (cpu_addr[14:9] <= last_blk);

    always @(posedge clk) begin
        img_mounted_d <= img_mounted;
        bk_we <= 1'b0;

        if (reset) begin
            state   <= S_IDLE;
            loading <= 1'b0;
            sd_rd   <= 1'b0;
            sd_wr   <= 1'b0;
        end else begin
            // Dirty tracking (a write lasts a few clocks; setting is idempotent).
            if (mounted && !loading && cpu_wr_backed)
                dirty[cpu_addr[14:9]] <= 1'b1;

            if (flush_ctr != 26'd0) flush_ctr <= flush_ctr - 26'd1;

            case (state)
                S_IDLE: begin
                    if (img_mounted && !img_mounted_d) begin
                        // New image (or unmount, size 0).
                        mounted <= (img_size >= 64'd16384);
                        ro      <= img_readonly;
                        dirty   <= 64'd0;
                        last_blk <= (img_size >= 64'd32768) ? 6'd63 : 6'd31;
                        if (img_size >= 64'd16384) begin
                            loading <= 1'b1;
                            blk     <= 6'd0;
                            state   <= S_LOAD_REQ;
                        end
                    end else if (mounted && !ro && !defer && (dirty != 64'd0) && (flush_ctr == 26'd0)) begin
                        blk      <= next_dirty;
                        dirty[next_dirty] <= 1'b0;   // writes during the copy set it again
                        copy_ctr <= 10'd0;
                        state    <= S_COPY;
                    end
                end

                // Load: read each block; bytes go straight into the machine.
                S_LOAD_REQ: begin
                    sd_lba <= {26'd0, blk};
                    sd_rd  <= 1'b1;
                    if (sd_ack) begin
                        sd_rd <= 1'b0;
                        state <= S_LOAD_XFER;
                    end
                end
                S_LOAD_XFER: begin
                    if (sd_buff_wr) begin
                        bk_addr  <= {blk, sd_buff_addr};
                        bk_wdata <= sd_buff_dout;
                        bk_we    <= 1'b1;
                    end
                    if (!sd_ack) begin
                        if (blk == last_blk) begin
                            loading   <= 1'b0;
                            flush_ctr <= FLUSH_CLKS[25:0];
                            state     <= S_IDLE;
                        end else begin
                            blk   <= blk + 6'd1;
                            state <= S_LOAD_REQ;
                        end
                    end
                end

                // Save: copy the block into the buffer, then write it. The
                // byte for the address set at count k is in bk_rdata at k+4
                // (bk_addr register, then the memory's three clocks).
                S_COPY: begin
                    bk_addr <= {blk, copy_ctr[8:0]};
                    if (copy_ctr >= 10'd4) buff[copy_ctr[8:0] - 9'd4] <= bk_rdata;
                    if (copy_ctr == 10'd515) begin
                        state <= S_SAVE_REQ;
                    end else begin
                        copy_ctr <= copy_ctr + 10'd1;
                    end
                end
                S_SAVE_REQ: begin
                    sd_lba <= {26'd0, blk};
                    sd_wr  <= 1'b1;
                    if (sd_ack) begin
                        sd_wr <= 1'b0;
                        state <= S_SAVE_XFER;
                    end
                end
                S_SAVE_XFER: begin
                    if (!sd_ack) begin
                        // Next dirty block now; wait a period once all are clean.
                        if (dirty == 64'd0) flush_ctr <= FLUSH_CLKS[25:0];
                        state <= S_IDLE;
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
