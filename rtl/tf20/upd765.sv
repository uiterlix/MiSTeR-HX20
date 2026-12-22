// NEC uPD765A floppy disk controller, in the way the TF-20 connects it:
// 4 MHz clock (mini-floppy, so the datasheet's times are doubled), non-DMA
// mode (Specify), READY tied high.
//
// All commands are here. The disk side is byte cells (tf20_drive), not a bit
// stream, and the disks have sectors of one kind only: MFM, N = 1, IDs equal
// to the place on the disk, no deleted-data marks. What follows from that:
//   - an FM command, or another N, finds nothing, as on such a disk;
//   - Write Deleted Data writes the data, the mark is lost;
//   - Format writes the filler into the sectors whose IDs the disk image can
//     express (C, H as the place, R = 1..16, N = 1) and drops others; the
//     order of the sectors on the track is not kept.
//
// Reading the main status register or data register has no effect until the
// read strobe, which must come at the end of the bus cycle.
module upd765 #(
    parameter integer CLK_KHZ = 50_000
) (
    input  wire       clk,
    input  wire       reset,

    input  wire       a0,           // 0: main status, 1: data
    input  wire       rd,           // one clock, at the end of a read
    input  wire       wr,           // one clock
    input  wire [7:0] din,
    output wire [7:0] dout,
    output wire       irq,
    input  wire       tc,           // one clock

    // Seeking: each unit has its own step pulses.
    output reg  [3:0] step,
    output reg        step_in,
    input  wire [3:0] trk0,

    // The selected unit and side.
    output reg  [1:0] us,
    output reg        hd,
    input  wire       wprot,
    input  wire       cell_end,     // byte cell over; the rest describes it
    input  wire       index,
    input  wire       in_sector,
    input  wire [3:0] sec,
    input  wire [8:0] off,
    input  wire [5:0] cyl,
    input  wire [7:0] rdata,
    output reg        we,
    output reg  [3:0] wsec,
    output reg  [7:0] waddr,
    output reg  [7:0] wdata,
    output reg        wdone
);
    // Places in a sector (see tf20_drive): last cell of the ID's CRC, the
    // first request for write data, the data field, the last cell of its CRC.
    localparam [8:0] O_ID = 9'd21, O_WREQ = 9'd43, O_DATA = 9'd60,
                     O_DEND = 9'd315, O_CRC = 9'd317;

    // ------------------------------------------------------------- 1 ms
    reg [$clog2(CLK_KHZ)-1:0] ms_cnt;
    reg ms;
    always @(posedge clk) begin
        ms     <= (ms_cnt == CLK_KHZ[$clog2(CLK_KHZ)-1:0] - 1'd1);
        ms_cnt <= (reset || (ms_cnt == CLK_KHZ[$clog2(CLK_KHZ)-1:0] - 1'd1)) ? '0 : ms_cnt + 1'd1;
    end

    // -------------------------------------------------------- registers
    typedef enum logic [3:0] {
        P_COMMAND,      // waiting for a command byte
        P_PARAM,        // collecting parameters
        P_START,        // all parameters are in
        P_HEAD,         // head load time
        P_SEARCH,       // looking for a sector ID
        P_DATA,         // in the sector's data field
        P_NEXT,         // sector done: go on or stop
        P_FORMAT,
        P_FINISH,       // prepare the result
        P_RESULT
    } phase_t;
    phase_t phase;

    reg [7:0]  cmd;
    reg [7:0]  prm [0:7];
    reg [3:0]  n_prm, i_prm;
    reg [7:0]  res [0:6];
    reg [2:0]  n_res, i_res;
    reg [3:0]  srt;
    reg [3:0]  hut;
    reg [6:0]  hlt;
    reg        nd;

    reg        rqm;                 // bytes of command and result
    reg [9:0]  rqm_cnt;             // pause between them
    reg        exec;                // execution phase of a data command
    reg        dreq, ddir;          // data byte wanted / its direction (1: read)
    reg [7:0]  dreg;
    reg        res_irq;
    reg [3:0]  sk_busy, sk_pend;    // seek under way / its interrupt waiting
    reg [7:0]  sk_st0 [0:3];
    reg [7:0]  pcn [0:3], ncn [0:3];

    wire [4:0] op = cmd[4:0];
    wire is_read   = (op == 5'h06) || (op == 5'h0C);
    wire is_rtrack = (op == 5'h02);
    wire is_write  = (op == 5'h05) || (op == 5'h09);
    wire is_scan   = (op == 5'h11) || (op == 5'h19) || (op == 5'h1D);
    wire is_readid = (op == 5'h0A);
    wire is_format = (op == 5'h0D);
    wire mt = cmd[7], mf = cmd[6], sk = cmd[5];

    wire cb = (phase != P_COMMAND);
    // The data register is offered in the execution phase too; in DMA mode
    // the main status register does not show it.
    wire       host    = (phase == P_COMMAND) || (phase == P_PARAM) || (phase == P_RESULT);
    wire       rqm_any = exec ? (dreq && nd) : (rqm && host);
    wire       dio     = exec ? (nd && ddir) : (phase == P_RESULT);
    wire [7:0] msr     = {rqm_any, dio, exec && nd, cb, sk_busy};
    assign dout = a0 ? (exec ? dreg : res[i_res]) : msr;
    // Seek interrupts wait while a command is being handled.
    assign irq  = res_irq || (exec && dreq) || ((|sk_pend) && !cb);

    localparam [9:0] RQM_PAUSE = 10'(CLK_KHZ * 12 / 1000);     // 12 us

    // Number of parameter bytes; F: invalid command.
    function automatic [3:0] params(input [7:0] c);
        case (c[4:0])
            5'h02, 5'h05, 5'h06, 5'h09, 5'h0C, 5'h11, 5'h19, 5'h1D: params = 4'd8;
            5'h03: params = 4'd2;
            5'h04, 5'h07, 5'h0A: params = 4'd1;
            5'h08: params = 4'd0;
            5'h0D: params = 4'd5;
            5'h0F: params = 4'd2;
            default: params = 4'hF;
        endcase
    endfunction

    // --------------------------------------------------- seek, per unit
    // A step every (16 - SRT) x 2 ms. Recalibrate gives up after 77 steps.
    reg [5:0]  sk_wait [0:3];
    reg [7:0]  sk_steps [0:3];
    reg [3:0]  sk_recal;
    reg [3:0]  rst_cnt;
    wire [5:0] srt_ms = {5'd16 - {1'b0, srt}, 1'b0};

    // -------------------------------------------------------- execution
    reg [7:0]  c, h, r, n;          // the ID being looked for
    reg [7:0]  st1, st2;
    reg        abnormal;            // IC = 01
    reg        hl;                  // head loaded
    reg [1:0]  hl_us;
    reg [9:0]  hl_cnt;              // ms
    reg [1:0]  idx;                 // index holes since the last sector
    reg        id_seen;
    reg        tc_seen;
    reg        dfull;               // a byte from the CPU waits in dreg
    reg        scan_neq, scan_bad;  // scan: difference seen / condition failed
    reg [3:0]  fsec;                // format: sector counter
    reg [2:0]  fid;                 // format: ID bytes received
    reg        fmt_on, fmt_ok;
    reg [7:0]  fmt_sc;
    reg [3:0]  fmt_r;

    wire [7:0] eot = prm[5];
    wire [7:0] st3 = {1'b0, wprot, 1'b1, trk0[us], 1'b1, hd, us};
    wire       id_ok   = (r == {4'd0, sec} + 8'd1) && (c == {2'd0, cyl}) && (h == {7'd0, hd}) && (n == 8'd1);
    wire       id_cell = cell_end && in_sector && (off == O_ID);
    wire       d_cell  = cell_end && in_sector && (off >= O_DATA) && (off <= O_DEND);
    wire       w_cell  = cell_end && in_sector && (off >= O_DATA - 9'd1) && (off < O_DEND);

    task finish(input bad);
        begin
            abnormal <= bad;
            phase    <= P_FINISH;
            dreq     <= 1'b0;
        end
    endtask

    integer u;
    always @(posedge clk) begin : main
        reg [7:0] cpu;
        reg       tc_now;
        step  <= 4'd0;
        we    <= 1'b0;
        wdone <= 1'b0;
        if (reset) begin
            phase <= P_COMMAND; cmd <= 8'd0; n_prm <= 4'd0; i_prm <= 4'd0;
            n_res <= 3'd0; i_res <= 3'd0; rqm <= 1'b1; rqm_cnt <= 10'd0;
            exec <= 1'b0; dreq <= 1'b0; ddir <= 1'b0; dreg <= 8'd0; res_irq <= 1'b0;
            sk_busy <= 4'd0; sk_pend <= 4'd0; sk_recal <= 4'd0; rst_cnt <= 4'd0;
            us <= 2'd0; hd <= 1'b0; step_in <= 1'b0;
            srt <= 4'd0; hut <= 4'd0; hlt <= 7'd0; nd <= 1'b0;
            hl <= 1'b0; hl_us <= 2'd0; hl_cnt <= 10'd0;
            c <= 8'd0; h <= 8'd0; r <= 8'd0; n <= 8'd0; st1 <= 8'd0; st2 <= 8'd0;
            abnormal <= 1'b0; idx <= 2'd0; id_seen <= 1'b0; tc_seen <= 1'b0;
            dfull <= 1'b0; scan_neq <= 1'b0; scan_bad <= 1'b0;
            fsec <= 4'd0; fid <= 3'd0; fmt_on <= 1'b0; fmt_ok <= 1'b0; fmt_sc <= 8'd0; fmt_r <= 4'd0;
            wsec <= 4'd0; waddr <= 8'd0; wdata <= 8'd0;
            for (u = 0; u < 4; u = u + 1) begin
                pcn[u] <= 8'd0; ncn[u] <= 8'd0; sk_st0[u] <= 8'd0;
                sk_wait[u] <= 6'd0; sk_steps[u] <= 8'd0;
            end
            for (u = 0; u < 8; u = u + 1) prm[u] <= 8'd0;
            for (u = 0; u < 7; u = u + 1) res[u] <= 8'd0;
        end else begin
            // READY is high when the reset ends: the controller sees all
            // four units become ready, and reports it like the end of a seek
            // (datasheet: within 1.024 ms, twice that at 4 MHz).
            if (ms && rst_cnt != 4'd3) begin
                rst_cnt <= rst_cnt + 4'd1;
                if (rst_cnt == 4'd1) begin
                    sk_pend <= 4'hF;
                    for (u = 0; u < 4; u = u + 1) sk_st0[u] <= {6'b110000, u[1:0]};
                end
            end

            // Seeks run on their own, several at a time.
            if (ms) for (u = 0; u < 4; u = u + 1) if (sk_busy[u]) begin
                if (sk_wait[u] != 6'd0) begin
                    sk_wait[u] <= sk_wait[u] - 6'd1;
                end else if (sk_recal[u] ? (trk0[u] || sk_steps[u] == 8'd77) : (pcn[u] == ncn[u])) begin
                    sk_busy[u] <= 1'b0;
                    sk_pend[u] <= 1'b1;
                    sk_st0[u]  <= {(sk_recal[u] && !trk0[u]) ? 4'b0111 : 4'b0010, 2'b00, u[1:0]};
                    if (sk_recal[u]) pcn[u] <= 8'd0;
                end else begin
                    step[u]     <= 1'b1;
                    step_in     <= !sk_recal[u] && (ncn[u] > pcn[u]);
                    pcn[u]      <= (!sk_recal[u] && (ncn[u] > pcn[u])) ? pcn[u] + 8'd1 : pcn[u] - 8'd1;
                    sk_steps[u] <= sk_steps[u] + 8'd1;
                    sk_wait[u]  <= srt_ms - 6'd1;
                end
            end

            // Head load and unload.
            if (ms && hl_cnt != 10'd0) begin
                hl_cnt <= hl_cnt - 10'd1;
                if (hl_cnt == 10'd1 && phase != P_HEAD) hl <= 1'b0;
            end

            // --------------------------------------- command and result
            if (rqm_cnt != 10'd0) begin
                rqm_cnt <= rqm_cnt - 10'd1;
                if (rqm_cnt == 10'd1) rqm <= 1'b1;
            end

            if (tc && exec) tc_seen <= 1'b1;
            tc_now = tc_seen;
            if (exec && dreq && a0 && ((ddir && rd) || (!ddir && wr))) begin
                dreq <= 1'b0;
                if (!ddir) begin
                    dreg  <= din;
                    dfull <= 1'b1;
                end
            end
            cpu = dfull ? dreg : 8'h00;     // after TC: zeros
            if (tc_now) dreq <= 1'b0;

            case (phase)
                P_COMMAND: if (wr && a0 && rqm) begin
                    cmd     <= din;
                    n_prm   <= params(din);
                    i_prm   <= 4'd0;
                    rqm     <= 1'b0;
                    rqm_cnt <= RQM_PAUSE;
                    phase   <= (params(din) == 4'hF || params(din) == 4'd0) ? P_START : P_PARAM;
                end

                P_PARAM: if (wr && a0 && rqm) begin
                    prm[i_prm[2:0]] <= din;
                    i_prm   <= i_prm + 4'd1;
                    rqm     <= 1'b0;
                    rqm_cnt <= RQM_PAUSE;
                    if (i_prm == 4'd0 && op != 5'h03) begin
                        us <= din[1:0];
                        hd <= din[2];
                    end
                    if (i_prm + 4'd1 == n_prm) phase <= P_START;
                end

                P_START: begin
                    st1 <= 8'd0; st2 <= 8'd0; abnormal <= 1'b0;
                    idx <= 2'd0; id_seen <= 1'b0; tc_seen <= 1'b0;
                    dreq <= 1'b0; dfull <= 1'b0;
                    scan_neq <= 1'b0; scan_bad <= 1'b0;
                    c <= prm[1]; h <= prm[2]; r <= prm[3]; n <= prm[4];
                    fmt_on <= 1'b0; fmt_sc <= 8'd0; fsec <= 4'd0; fid <= 3'd0; fmt_ok <= 1'b0;
                    i_res <= 3'd0;
                    case (op)
                        5'h03: begin
                            srt <= prm[0][7:4]; hut <= prm[0][3:0];
                            hlt <= prm[1][7:1]; nd  <= prm[1][0];
                            phase <= P_COMMAND;
                        end
                        5'h04: begin
                            res[0] <= st3; n_res <= 3'd1; phase <= P_RESULT;
                        end
                        5'h07, 5'h0F: begin
                            sk_busy[us]  <= 1'b1;
                            sk_pend[us]  <= 1'b0;
                            sk_recal[us] <= (op == 5'h07);
                            sk_wait[us]  <= 6'd0;
                            sk_steps[us] <= 8'd0;
                            ncn[us]      <= prm[1];
                            phase        <= P_COMMAND;
                        end
                        5'h08: begin
                            // The lowest unit that has something to report.
                            res[0] <= 8'h80; n_res <= 3'd1; phase <= P_RESULT;
                            for (u = 3; u >= 0; u = u - 1) if (sk_pend[u]) begin
                                res[0] <= sk_st0[u];
                                res[1] <= pcn[u];
                                n_res  <= 3'd2;
                            end
                            if (sk_pend[0])      sk_pend[0] <= 1'b0;
                            else if (sk_pend[1]) sk_pend[1] <= 1'b0;
                            else if (sk_pend[2]) sk_pend[2] <= 1'b0;
                            else                 sk_pend[3] <= 1'b0;
                        end
                        default: if (n_prm == 4'hF) begin
                            res[0] <= 8'h80; n_res <= 3'd1; phase <= P_RESULT;
                        end else begin
                            // A data command: load the head, or go straight
                            // on if it is still down on this unit.
                            exec  <= !is_readid;
                            ddir  <= is_read || is_rtrack;
                            phase <= P_HEAD;
                            if (!(hl && hl_us == us)) begin
                                hl     <= 1'b1;
                                hl_us  <= us;
                                hl_cnt <= {1'b0, (hlt == 7'd0) ? 7'd127 : hlt, 2'b00};
                            end else hl_cnt <= 10'd0;
                        end
                    endcase
                end

                P_HEAD: if ((is_write || is_format) && wprot) begin
                    st1[1] <= 1'b1;
                    finish(1'b1);
                end else if (hl_cnt == 10'd0) begin
                    phase <= is_format ? P_FORMAT : P_SEARCH;
                end

                P_SEARCH: begin
                    if (tc_now) begin
                        finish(1'b0);
                    end else if (cell_end && index) begin
                        idx <= idx + 2'd1;
                        if (idx == 2'd1) begin
                            // Not found in a whole turn.
                            if (!id_seen) st1[0] <= 1'b1; else st1[2] <= 1'b1;
                            finish(1'b1);
                        end
                    end else if (id_cell && mf) begin
                        id_seen <= 1'b1;
                        if (is_readid) begin
                            c <= {2'd0, cyl}; h <= {7'd0, hd}; r <= {4'd0, sec} + 8'd1; n <= 8'd1;
                            finish(1'b0);
                        end else if (is_rtrack) begin
                            // Every sector in turn, from the index hole on.
                            if (idx != 2'd0 || (sec == 4'd0)) begin
                                if (!id_ok) st1[2] <= 1'b1;
                                phase <= P_DATA;
                                idx   <= 2'd0;
                            end
                        end else if (id_ok) begin
                            st2[4] <= 1'b0;
                            idx    <= 2'd0;
                            // Read Deleted Data with SK passes over sectors
                            // without the mark, which is all of them.
                            phase  <= (op == 5'h0C && sk) ? P_NEXT : P_DATA;
                        end else if (c != {2'd0, cyl}) begin
                            st2[4] <= 1'b1;
                        end
                    end
                end

                P_DATA: begin
                    if (ddir) begin
                        if (d_cell && !tc_now) begin
                            if (dreq) begin
                                st1[4] <= 1'b1;
                                finish(1'b1);
                            end else begin
                                dreg <= rdata;
                                dreq <= 1'b1;
                            end
                        end
                    end else if (is_write) begin
                        if (cell_end && in_sector && off == O_WREQ && !tc_now) dreq <= 1'b1;
                        if (w_cell) begin
                            if (dreq && !tc_now) begin
                                st1[4]  <= 1'b1;
                                wsec    <= sec;
                                wdone   <= (off != O_DATA - 9'd1);
                                finish(1'b1);
                            end else begin
                                we    <= 1'b1;
                                wsec  <= sec;
                                waddr <= off[7:0] - 8'd59;
                                wdata <= cpu;
                                dfull <= 1'b0;
                                if (off != O_DEND - 9'd1 && !tc_now) dreq <= 1'b1;
                            end
                        end
                    end else begin
                        // Scan: the CPU's byte against the disk's; FF on
                        // either side matches anything.
                        if (cell_end && in_sector && off == O_WREQ && !tc_now) dreq <= 1'b1;
                        if (d_cell) begin
                            if (dreq && !tc_now) begin
                                st1[4] <= 1'b1;
                                finish(1'b1);
                            end else begin
                                if (dfull && cpu != 8'hFF && rdata != 8'hFF && cpu != rdata && !scan_neq) begin
                                    scan_neq <= 1'b1;
                                    scan_bad <= (op == 5'h11) || (op == 5'h19 && rdata > cpu)
                                                              || (op == 5'h1D && rdata < cpu);
                                end
                                dfull <= 1'b0;
                                if (off != O_DEND && !tc_now) dreq <= 1'b1;
                            end
                        end
                    end
                    if (cell_end && in_sector && off == O_CRC && phase == P_DATA) begin
                        if (ddir && dreq && !tc_now) begin
                            st1[4] <= 1'b1;         // the last byte was not read
                            finish(1'b1);
                        end else begin
                            if (is_write) begin
                                wsec  <= sec;
                                wdone <= 1'b1;
                            end
                            phase <= P_NEXT;
                        end
                    end
                end

                // C, H, R after a sector (datasheet, table "result phase").
                P_NEXT: begin
                    phase    <= P_SEARCH;
                    scan_neq <= 1'b0;
                    scan_bad <= 1'b0;
                    if (op == 5'h0C && !sk) st2[6] <= 1'b1;     // no mark on it
                    if (is_scan && !scan_bad) begin
                        st2[3] <= !scan_neq;                    // equal
                        st2[2] <= 1'b0;
                        finish(1'b0);
                    end else if (r == eot && !tc_now) begin
                        if (mt && !hd) begin
                            hd <= 1'b1;
                            h  <= {h[7:1], 1'b1};
                            r  <= 8'd1;
                        end else if (is_scan) begin
                            st2[2] <= 1'b1;                     // not satisfied
                            finish(1'b0);
                        end else if (is_rtrack) begin
                            finish(1'b0);
                        end else begin
                            st1[7] <= 1'b1;                     // end of cylinder
                            finish(1'b1);
                        end
                    end else begin
                        if (r != eot) begin
                            r <= r + (is_scan ? prm[7] : 8'd1);
                        end else begin
                            r <= 8'd1;
                            if (mt) h <= {h[7:1], ~h[0]};
                            if (!mt || hd) c <= c + 8'd1;
                        end
                        if (tc_now || (op == 5'h0C && !sk)) finish(1'b0);
                    end
                end

                // For every sector four bytes: C, H, R, N.
                P_FORMAT: begin
                    if (dfull) begin
                        dfull <= 1'b0;
                        fid   <= fid + 3'd1;
                        case (fid[1:0])
                            2'd0: fmt_ok <= (dreg == {2'd0, cyl});
                            2'd1: if (dreg != {7'd0, hd}) fmt_ok <= 1'b0;
                            2'd2: begin
                                fmt_r <= dreg[3:0] - 4'd1;
                                if (dreg == 8'd0 || dreg > 8'd16) fmt_ok <= 1'b0;
                            end
                            default: if (dreg != 8'd1 || prm[1] != 8'd1 || !mf) fmt_ok <= 1'b0;
                        endcase
                        if (fid != 3'd3) dreq <= 1'b1;
                    end
                    if (cell_end) begin
                        if (index) begin
                            if (fmt_on) finish(1'b0);
                            else begin
                                fmt_on <= 1'b1;
                                fsec   <= 4'd0;
                                fid    <= 3'd0;
                                dreq   <= (prm[2] != 8'd0);
                            end
                        end else if (fmt_on && in_sector && fmt_sc != prm[2]) begin
                            if (off == 9'd15 && fid != 3'd4) begin
                                st1[4] <= 1'b1;
                                finish(1'b1);
                            end
                            if (w_cell && fmt_ok) begin
                                we    <= 1'b1;
                                wsec  <= fmt_r;
                                waddr <= off[7:0] - 8'd59;
                                wdata <= prm[4];
                            end
                            if (off == O_CRC) begin
                                wsec   <= fmt_r;
                                wdone  <= fmt_ok;
                                fmt_sc <= fmt_sc + 8'd1;
                                fid    <= 3'd0;
                                if (fmt_sc + 8'd1 != prm[2] && sec != 4'd15) dreq <= 1'b1;
                            end
                        end
                    end
                end

                P_FINISH: begin
                    exec    <= 1'b0;
                    dreq    <= 1'b0;
                    res_irq <= 1'b1;
                    hl_cnt  <= (hut == 4'd0) ? 10'd512 : {1'b0, hut, 5'd0};
                    res[0]  <= {1'b0, abnormal, 3'b000, hd, us};
                    res[1]  <= st1;
                    res[2]  <= st2;
                    res[3]  <= c;
                    res[4]  <= h;
                    res[5]  <= r;
                    res[6]  <= n;
                    n_res   <= 3'd7;
                    i_res   <= 3'd0;
                    phase   <= P_RESULT;
                end

                P_RESULT: if (rd && a0 && rqm) begin
                    res_irq <= 1'b0;
                    rqm     <= 1'b0;
                    rqm_cnt <= RQM_PAUSE;
                    i_res   <= i_res + 3'd1;
                    if (i_res + 3'd1 == n_res) begin
                        phase <= P_COMMAND;
                        i_res <= 3'd0;
                    end
                end

                default: phase <= P_COMMAND;
            endcase
        end
    end
endmodule
