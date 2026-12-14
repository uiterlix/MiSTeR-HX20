// HX-20 external cassette (CAS1:) tape deck: play, record and wind.
//
// Streams a WAV image mounted through the MiSTer SD block interface
// (OSD "S1" slot).  The memory model toggles `step` once per sample period
// (<rate>/614400 per slave E-cycle) while the slave's remote/motor line is
// on.  On every step the deck either plays one sample (drives slave P32 via
// `level`) or, while recording, writes the level of slave P33 (`tape_out`)
// into the image at the same position.
//
// - Supports PCM WAV, 8-bit unsigned or 16-bit signed, any channel count
//   (first channel used for playback, all channels written when recording),
//   any sample rate up to 48 kHz.  Files without a RIFF header are treated
//   as raw 8-bit 44.1 kHz.
// - 4 x 512 byte ring buffer (dual-port BRAM).  Blocks are prefetched ahead
//   of the tape position; recorded blocks are written back to the image.
//   An image can only be overwritten, never extended: record onto a blank
//   WAV ("blank tape", see tools/make_blank_tape.py).
// - Recording starts automatically (like REC+PLAY on a deck) when, with the
//   motor running, the slave drives P33 as an output and it changes level
//   (that only happens during SAVE).  It stops when the motor stops.
//   Read-only images are never written.
// - Tape position persists across LOAD/SAVE like a real recorder.
//   `rewind` (or mounting again) restarts at the beginning; `wind_back` /
//   `wind_fwd` move the tape 10 seconds.
// - `counter_bcd` shows the position as MM:SS, `total_bcd` the length.
module hx20_tape_player (
    input  wire        clk,
    input  wire        reset,

    // MiSTer SD block interface (this drive's slice)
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

    input  wire        rewind,
    input  wire        wind_back,    // rising edge: back wind_secs
    input  wire        wind_fwd,     // rising edge: forward wind_secs
    input  wire [7:0]  wind_secs,    // wind step in seconds (OSD: 10)
    input  wire        step,         // TOGGLES once per sample period
    input  wire        motor,        // cassette remote (motor) on
    input  wire        tape_out,     // slave P33 level (cassette write data)
    input  wire        tape_out_en,  // slave P33 is an output (auto-record on edges)
    input  wire        rec_req,      // record while the motor runs (explicit REC)
    output reg         level,
    output wire        inserted,     // tape loaded and not at end
    output wire        mounted,      // an image is mounted (any state but empty)
    output wire        recording,
    output wire        at_bot,       // tape at its beginning
    output wire        at_eot,       // tape at its end
    output reg  [16:0] rate,
    output reg  [3:0]  state_dbg,
    output wire        blk_dbg,      // toggles on every completed block transfer
    output reg  [15:0] counter_bcd,  // tape position as BCD MM:SS
    output reg  [15:0] total_bcd     // total audio length as BCD MM:SS
);

    // ------------------------------------------------------------------
    // Ring buffer: slot = block[1:0].  Port A: SD side, port B: deck side.
    // ------------------------------------------------------------------
    reg  [1:0]  io_slot;          // slot of the SD transfer in progress
    reg  [10:0] rd_addr;          // port B address
    reg         wr_b;
    reg  [7:0]  wd_b;
    reg         xfer_wr;          // SD transfer in progress is a write-back
    wire [7:0]  qa;
    wire [7:0]  rd_q;
    wire        wr_a = sd_ack && sd_buff_wr && !xfer_wr;

`ifdef SYNTHESIS
    // Explicit M10K: Quartus does not infer a true dual-port RAM with two
    // write ports from the behavioural description (it used 17k registers).
    altsyncram ring_mem (
        .clock0(clk), .address_a({io_slot, sd_buff_addr}), .data_a(sd_buff_dout),
        .wren_a(wr_a), .q_a(qa),
        .clock1(clk), .address_b(rd_addr), .data_b(wd_b), .wren_b(wr_b), .q_b(rd_q),
        .aclr0(1'b0), .aclr1(1'b0), .addressstall_a(1'b0), .addressstall_b(1'b0),
        .byteena_a(1'b1), .byteena_b(1'b1), .clocken0(1'b1), .clocken1(1'b1),
        .clocken2(1'b1), .clocken3(1'b1), .eccstatus(), .rden_a(1'b1), .rden_b(1'b1)
    );
    defparam
        ring_mem.numwords_a = 2048, ring_mem.widthad_a = 11, ring_mem.width_a = 8,
        ring_mem.numwords_b = 2048, ring_mem.widthad_b = 11, ring_mem.width_b = 8,
        ring_mem.intended_device_family = "Cyclone V",
        ring_mem.lpm_type = "altsyncram",
        ring_mem.operation_mode = "BIDIR_DUAL_PORT",
        ring_mem.outdata_aclr_a = "NONE", ring_mem.outdata_aclr_b = "NONE",
        ring_mem.outdata_reg_a = "UNREGISTERED", ring_mem.outdata_reg_b = "UNREGISTERED",
        ring_mem.power_up_uninitialized = "FALSE",
        ring_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        ring_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        ring_mem.width_byteena_a = 1, ring_mem.width_byteena_b = 1,
        ring_mem.clock_enable_input_a = "BYPASS", ring_mem.clock_enable_input_b = "BYPASS",
        ring_mem.clock_enable_output_a = "BYPASS", ring_mem.clock_enable_output_b = "BYPASS";
`else
    reg  [7:0]  ring [0:2047];
    reg  [7:0]  qa_r, rd_q_r;
    always @(posedge clk) begin
        if (wr_a) ring[{io_slot, sd_buff_addr}] <= sd_buff_dout;
        qa_r <= ring[{io_slot, sd_buff_addr}];
    end
    always @(posedge clk) begin
        if (wr_b) ring[rd_addr] <= wd_b;
        rd_q_r <= ring[rd_addr];
    end
    assign qa   = qa_r;
    assign rd_q = rd_q_r;
`endif
    assign sd_buff_din = qa;

    // ------------------------------------------------------------------
    // Deck state
    // ------------------------------------------------------------------
    localparam [3:0] S_EMPTY   = 4'd0,
                     S_HDR_RD  = 4'd1,
                     S_HDR     = 4'd2,
                     S_PLAY    = 4'd3,
                     S_EOT     = 4'd4,
                     S_ERROR   = 4'd5,
                     S_RESTART = 4'd6,
                     S_LEN     = 4'd7,
                     S_SEEK    = 4'd8,
                     S_CALC    = 4'd9;

    reg  [3:0]  state;
    reg  [31:0] file_size;
    reg  [31:0] data_start;
    reg  [31:0] data_end;
    reg  [31:0] pos;          // absolute byte offset of the next frame
    reg  [15:0] frame_bytes;  // block_align
    reg         is16;
    reg  [22:0] fetch_blk;    // next block to read ahead
    reg         xfer;         // SD transfer in progress
    reg         ack_seen;
    reg         ro;           // image is read-only

    // header parser
    reg  [9:0]  hp;
    reg  [3:0]  hstep;
    reg  [2:0]  hbyte;
    reg  [31:0] hword;
    reg  [31:0] chunk_id;
    reg  [31:0] chunk_sz;
    reg         rd_wait;

    // playback / record pipeline
    reg  [1:0]  pstage;
    reg         step_d;
    reg  [1:0]  step_pend;
    reg         rec;          // recording this motor run
    reg         rec_lvl;      // level being written
    reg  [15:0] rec_idx;      // byte within the frame being written
    reg         tape_out_d;
    reg         motor_d;

    // write-back bookkeeping: one block being recorded, one queued
    reg         dirty;
    reg  [22:0] dirty_blk;
    reg         wb_pend;
    reg  [22:0] wb_blk;

    // MM:SS engine: divides a byte count by bytes-per-second
    reg  [31:0] bps;          // bytes per second
    reg  [16:0] sec_div;      // samples into the current counter second
    reg  [31:0] calc_rem;
    reg         calc_total;   // 1: computing total_bcd, 0: counter_bcd
    reg  [15:0] calc_bcd;
    reg  [16:0] calc_smp;
    reg  [31:0] seek_pos;
    wire [31:0] wind_len = bps * {24'd0, wind_secs};

    reg img_mounted_d, rewind_d, wind_back_d, wind_fwd_d;

    reg         wb_tgl;
    wire        step_new  = (step != step_d);
    wire        rec_busy  = (rec_idx != 16'd0);
    wire        deck_idle = (pstage == 2'd0) && !rec_busy;
    wire [31:0] wpos      = pos + {16'd0, rec_idx};       // byte being recorded
    wire [22:0] wblk      = wpos[31:9];
    wire [22:0] cur_blk   = pos[31:9];
    wire [31:0] end_blk_n = (data_end + 32'd511) >> 9;
    wire        blk_ready = (cur_blk < fetch_blk);
    wire        step_take = (state == S_PLAY) && deck_idle && (step_pend != 2'd0) &&
                            (pos < data_end) && blk_ready &&
                            !(xfer && !xfer_wr && (cur_blk == fetch_blk));
    wire        want_more = (fetch_blk < end_blk_n[22:0]) && (fetch_blk < cur_blk + 23'd4) &&
                            !(dirty   && (fetch_blk[1:0] == dirty_blk[1:0])) &&
                            !(wb_pend && (fetch_blk[1:0] == wb_blk[1:0]));
    wire        playing   = (state == S_PLAY);

    assign inserted  = playing;
    assign mounted   = (state != S_EMPTY);
    assign recording = rec;
    assign at_bot    = (state == S_PLAY) && (pos <= data_start);
    assign at_eot    = (state == S_EOT);
    assign blk_dbg   = fetch_blk[0] ^ wb_tgl;

    function automatic [15:0] bcd_mmss_inc(input [15:0] v);
        begin
            bcd_mmss_inc = v;
            if (v[3:0] != 4'd9) bcd_mmss_inc[3:0] = v[3:0] + 4'd1;
            else begin
                bcd_mmss_inc[3:0] = 4'd0;
                if (v[7:4] != 4'd5) bcd_mmss_inc[7:4] = v[7:4] + 4'd1;
                else begin
                    bcd_mmss_inc[7:4] = 4'd0;
                    if (v[11:8] != 4'd9) bcd_mmss_inc[11:8] = v[11:8] + 4'd1;
                    else begin
                        bcd_mmss_inc[11:8]  = 4'd0;
                        bcd_mmss_inc[15:12] = (v[15:12] == 4'd9) ? 4'd0 : v[15:12] + 4'd1;
                    end
                end
            end
        end
    endfunction

    // byte value written for a level: 8-bit unsigned FF/00, 16-bit signed 7FFF/8000
    function automatic [7:0] rec_byte(input lvl, input wide, input hi);
        begin
            if (wide && hi) rec_byte = lvl ? 8'h7F : 8'h80;
            else            rec_byte = lvl ? 8'hFF : 8'h00;
        end
    endfunction

    always @(posedge clk) begin
        state_dbg     <= state;
        img_mounted_d <= img_mounted;
        rewind_d      <= rewind;
        wind_back_d   <= wind_back;
        wind_fwd_d    <= wind_fwd;
        step_d        <= step;
        tape_out_d    <= tape_out;
        motor_d       <= motor;
        wr_b          <= 1'b0;
        if (step_new && !step_take) begin
            if (step_pend != 2'd3) step_pend <= step_pend + 2'd1;
        end else if (!step_new && step_take) begin
            step_pend <= step_pend - 2'd1;
        end

        if (reset) begin
            state       <= S_EMPTY;
            sd_rd       <= 1'b0;
            sd_wr       <= 1'b0;
            xfer        <= 1'b0;
            xfer_wr     <= 1'b0;
            ack_seen    <= 1'b0;
            level       <= 1'b0;
            rate        <= 17'd44100;
            file_size   <= 32'd0;
            pstage      <= 2'd0;
            step_pend   <= 2'd0;
            fetch_blk   <= 23'd0;
            pos         <= 32'd0;
            data_start  <= 32'd0;
            data_end    <= 32'd0;
            frame_bytes <= 16'd1;
            is16        <= 1'b0;
            rec         <= 1'b0;
            rec_idx     <= 16'd0;
            dirty       <= 1'b0;
            wb_pend     <= 1'b0;
            wb_tgl      <= 1'b0;
            ro          <= 1'b1;
            bps         <= 32'd44100;
            sec_div     <= 17'd0;
            counter_bcd <= 16'h0000;
            total_bcd   <= 16'h0000;
        end else begin
            // ---------------- SD transfer engine ----------------
            // Write-backs have priority over read-ahead so a recorded block
            // is on the card before its ring slot can be refilled.
            if (xfer) begin
                if (sd_ack) begin
                    sd_rd    <= 1'b0;
                    sd_wr    <= 1'b0;
                    ack_seen <= 1'b1;
                end else if (ack_seen) begin
                    xfer     <= 1'b0;
                    ack_seen <= 1'b0;
                    if (xfer_wr) begin
                        wb_pend <= 1'b0;
                        wb_tgl  <= ~wb_tgl;
                    end else begin
                        fetch_blk <= fetch_blk + 23'd1;
                    end
                end
            end else if (wb_pend) begin
                xfer     <= 1'b1;
                xfer_wr  <= 1'b1;
                ack_seen <= 1'b0;
                sd_wr    <= 1'b1;
                sd_lba   <= {9'd0, wb_blk};
                io_slot  <= wb_blk[1:0];
            end else if (((playing || (state == S_EOT)) && want_more) ||
                         (state == S_HDR_RD && fetch_blk == 23'd0)) begin
                xfer     <= 1'b1;
                xfer_wr  <= 1'b0;
                ack_seen <= 1'b0;
                sd_rd    <= 1'b1;
                sd_lba   <= {9'd0, fetch_blk};
                io_slot  <= fetch_blk[1:0];
            end

            // ---------------- record start / stop ----------------
            if (playing && motor && !ro &&
                ((tape_out_en && (tape_out != tape_out_d)) || rec_req))
                rec <= 1'b1;
            if (rec && (!motor || !playing) && !rec_busy && (pstage == 2'd0)) begin
                rec <= 1'b0;
                // flush the partly recorded block
                if (dirty && !wb_pend) begin
                    dirty   <= 1'b0;
                    wb_pend <= 1'b1;
                    wb_blk  <= dirty_blk;
                end
            end
            if (!rec && dirty && !wb_pend) begin
                dirty   <= 1'b0;
                wb_pend <= 1'b1;
                wb_blk  <= dirty_blk;
            end

            // ---------------- main state machine ----------------
            case (state)
                S_EMPTY, S_ERROR: ;

                S_RESTART: begin
                    sec_div     <= 17'd0;
                    counter_bcd <= 16'h0000;
                    // let transfers and pending write-backs finish first
                    if (!xfer && !wb_pend && !dirty) begin
                        fetch_blk <= 23'd0;
                        state     <= S_HDR_RD;
                    end
                end

                S_HDR_RD: begin
                    // wait for block 0 to land in slot 0
                    if (!xfer && (fetch_blk == 23'd1)) begin
                        state   <= S_HDR;
                        hstep   <= 4'd0;
                        hp      <= 10'd0;
                        hbyte   <= 3'd0;
                        rd_wait <= 1'b0;
                    end
                end

                S_HDR: begin
                    // Gather 32-bit little-endian words at hp..hp+3
                    // (2-cycle registered BRAM read per byte).
                    if (hbyte != 3'd4) begin
                        if (!rd_wait) begin
                            rd_addr <= {1'b0, hp + {7'd0, hbyte}};
                            rd_wait <= 1'b1;
                            pstage  <= 2'd0;
                        end else if (pstage != 2'd2) begin
                            pstage <= pstage + 2'd1;
                        end else begin
                            hword   <= {rd_q, hword[31:8]};
                            hbyte   <= hbyte + 3'd1;
                            rd_wait <= 1'b0;
                        end
                    end else begin
                        hbyte <= 3'd0;
                        case (hstep)
                            4'd0: begin // "RIFF" at 0
                                if (hword != 32'h4646_4952) begin
                                    // raw 8-bit unsigned stream
                                    data_start  <= 32'd0;
                                    data_end    <= file_size;
                                    frame_bytes <= 16'd1;
                                    is16        <= 1'b0;
                                    rate        <= 17'd44100;
                                    state       <= S_LEN;
                                    pos         <= 32'd0;
                                end else begin
                                    hp    <= 10'd12;
                                    hstep <= 4'd1;
                                    // defaults if no fmt chunk
                                    frame_bytes <= 16'd1;
                                    is16        <= 1'b0;
                                    rate        <= 17'd44100;
                                end
                            end
                            4'd1: begin // chunk id
                                chunk_id <= hword;
                                hp       <= hp + 10'd4;
                                hstep    <= 4'd2;
                            end
                            4'd2: begin // chunk size
                                chunk_sz <= hword;
                                if (chunk_id == 32'h6174_6164) begin        // "data"
                                    data_start <= {22'd0, hp} + 32'd4;
                                    pos        <= {22'd0, hp} + 32'd4;
                                    data_end   <= (({22'd0, hp} + 32'd4 + hword) > file_size) ?
                                                  file_size : ({22'd0, hp} + 32'd4 + hword);
                                    state      <= S_LEN;
                                end else if (chunk_id == 32'h2074_6D66) begin // "fmt "
                                    hp    <= hp + 10'd4;      // -> format/channels
                                    hstep <= 4'd3;
                                end else begin
                                    // skip chunk (word aligned); must stay inside block 0
                                    if (({22'd0, hp} + 32'd4 + hword + {31'd0, hword[0]}) > 32'd504)
                                        state <= S_ERROR;
                                    else begin
                                        hp    <= hp + 10'd4 + hword[9:0] + {9'd0, hword[0]};
                                        hstep <= 4'd1;
                                    end
                                end
                            end
                            4'd3: begin // format(16) channels(16)
                                if (hword[15:0] != 16'd1) state <= S_ERROR; // PCM only
                                hp    <= hp + 10'd4;
                                hstep <= 4'd4;
                            end
                            4'd4: begin // sample rate
                                rate  <= (hword > 32'd48000) ? 17'd48000 : hword[16:0];
                                hp    <= hp + 10'd8;      // skip byte rate
                                hstep <= 4'd5;
                            end
                            4'd5: begin // block_align(16) bits(16)
                                frame_bytes <= (hword[15:0] == 16'd0) ? 16'd1 : hword[15:0];
                                is16        <= (hword[31:16] == 16'd16);
                                // next chunk follows fmt: start + 8 + size
                                hp    <= hp + 10'd4 + chunk_sz[9:0] - 10'd16 + {9'd0, chunk_sz[0]};
                                hstep <= 4'd1;
                                if ((hword[31:16] != 16'd8) && (hword[31:16] != 16'd16))
                                    state <= S_ERROR;
                            end
                            default: state <= S_ERROR;
                        endcase
                    end
                end


                S_LEN: begin
                    // header parsed: work out the total length
                    bps        <= {15'd0, rate} * {16'd0, frame_bytes};
                    calc_rem   <= data_end - data_start;
                    calc_total <= 1'b1;
                    calc_bcd   <= 16'h0000;
                    calc_smp   <= 17'd0;
                    seek_pos   <= pos;
                    state      <= S_CALC;
                end

                S_SEEK: begin
                    // wind: wait until nothing is in flight, then move the
                    // tape and recompute the counter for the new position
                    if (!xfer && !wb_pend && !dirty && !rec) begin
                        pos        <= seek_pos;
                        fetch_blk  <= seek_pos[31:9];
                        calc_rem   <= seek_pos - data_start;
                        calc_total <= 1'b0;
                        calc_bcd   <= 16'h0000;
                        calc_smp   <= 17'd0;
                        state      <= S_CALC;
                    end
                end

                S_CALC: begin
                    // repeated subtraction: whole seconds, then samples
                    if ((bps != 32'd0) && (calc_rem >= bps)) begin
                        calc_rem <= calc_rem - bps;
                        calc_bcd <= bcd_mmss_inc(calc_bcd);
                    end else if (calc_total) begin
                        // round a partial last second up
                        total_bcd <= (calc_rem != 32'd0) ? bcd_mmss_inc(calc_bcd) : calc_bcd;
                        state     <= S_PLAY;
                    end else if ((calc_rem >= {16'd0, frame_bytes}) && (frame_bytes != 16'd0)) begin
                        calc_rem <= calc_rem - {16'd0, frame_bytes};
                        calc_smp <= calc_smp + 17'd1;
                    end else begin
                        counter_bcd <= calc_bcd;
                        sec_div     <= calc_smp;
                        state       <= (seek_pos >= data_end) ? S_EOT : S_PLAY;
                    end
                end

                S_EOT: begin
                    level <= 1'b0;
                end

                S_PLAY: begin
                    case (pstage)
                        2'd0: begin
                            if (rec_busy) begin
                                // write the remaining bytes of the frame
                                if (!dirty || (wblk == dirty_blk)) begin
                                    rd_addr <= wpos[10:0];
                                    wd_b    <= rec_byte(rec_lvl, is16, rec_idx[0]);
                                    wr_b    <= 1'b1;
                                    dirty     <= 1'b1;
                                    dirty_blk <= wblk;
                                    if (rec_idx + 16'd1 >= frame_bytes) begin
                                        rec_idx <= 16'd0;
                                        pos     <= pos + {16'd0, frame_bytes};
                                    end else begin
                                        rec_idx <= rec_idx + 16'd1;
                                    end
                                end else if (!wb_pend) begin
                                    // crossed into the next block: queue the full one
                                    wb_pend <= 1'b1;
                                    wb_blk  <= dirty_blk;
                                    dirty   <= 1'b0;
                                end
                            end else if (pos >= data_end) begin
                                state <= S_EOT;
                                level <= 1'b0;
                            end else if (step_take) begin
                                if (rec) begin
                                    // record one frame: start with byte 0 next cycle
                                    rec_lvl <= tape_out;
                                    level   <= 1'b0;   // nothing to read while recording
                                    rec_idx <= 16'd0;
                                    pstage  <= 2'd3;
                                end else begin
                                    rd_addr <= pos[10:0] + {10'd0, is16};
                                    pstage  <= 2'd1;
                                end
                                // advance the MM:SS counter (BCD, wraps at 99:59)
                                if (sec_div >= rate - 17'd1) begin
                                    sec_div     <= 17'd0;
                                    counter_bcd <= bcd_mmss_inc(counter_bcd);
                                end else begin
                                    sec_div <= sec_div + 17'd1;
                                end
                            end
                        end
                        2'd1: pstage <= 2'd2;
                        2'd2: begin
                            level  <= is16 ? ~rd_q[7] : (rd_q > 8'h80);
                            pos    <= pos + {16'd0, frame_bytes};
                            pstage <= 2'd0;
                        end
                        2'd3: begin
                            // first byte of a recorded frame
                            if (!dirty || (wblk == dirty_blk)) begin
                                rd_addr   <= wpos[10:0];
                                wd_b      <= rec_byte(rec_lvl, is16, 1'b0);
                                wr_b      <= 1'b1;
                                dirty     <= 1'b1;
                                dirty_blk <= wblk;
                                pstage    <= 2'd0;
                                if (frame_bytes <= 16'd1) pos <= pos + {16'd0, frame_bytes};
                                else                      rec_idx <= 16'd1;
                            end else if (!wb_pend) begin
                                wb_pend <= 1'b1;
                                wb_blk  <= dirty_blk;
                                dirty   <= 1'b0;
                            end
                        end
                        default: pstage <= 2'd0;
                    endcase
                end

                default: state <= S_EMPTY;
            endcase

            // ---------------- winding ----------------
            if (((wind_back && !wind_back_d) || (wind_fwd && !wind_fwd_d)) &&
                (playing || (state == S_EOT)) && !rec && (pstage == 2'd0) && !rec_busy) begin
                if (wind_fwd && !wind_fwd_d)
                    seek_pos <= ((data_end - pos) > wind_len) ? pos + wind_len : data_end;
                else
                    seek_pos <= ((pos - data_start) > wind_len) ? pos - wind_len : data_start;
                level     <= 1'b0;
                step_pend <= 2'd0;
                state     <= S_SEEK;
            end

            // ---------------- mount / rewind ----------------
            if ((img_mounted && !img_mounted_d) || (rewind && !rewind_d && (file_size != 32'd0))) begin
                if (img_mounted && !img_mounted_d) begin
                    file_size <= (img_size[63:32] != 32'd0) ? 32'hFFFF_FFFF : img_size[31:0];
                    ro        <= img_readonly;
                    // a new image: whatever was buffered belongs to the old one
                    dirty     <= 1'b0;
                    wb_pend   <= 1'b0;
                end
                if (img_mounted && !img_mounted_d && (img_size == 64'd0)) begin
                    state <= S_EMPTY;
                end else begin
                    state <= S_RESTART;
                end
                rec       <= 1'b0;
                rec_idx   <= 16'd0;
                level     <= 1'b0;
                pstage    <= 2'd0;
                step_pend <= 2'd0;
            end
        end
    end

endmodule
