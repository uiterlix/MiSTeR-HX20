// HD6301 on-chip serial communication interface (SCI), asynchronous NRZ mode
// with the internal bit-rate clock: 1 start bit, 8 data bits (LSB first),
// 1 stop bit. Both HX-20 CPUs program RMCR = $04 (E/16: 38400 baud at
// E = 614.4 kHz) and talk to each other through it.
//
// Register side effects follow the CPU's bus accesses (bus_ce marks one
// access of the address and rw shown); everything else runs on e_ce, one
// pulse per real E cycle, so the SCI also runs while its CPU sleeps.
//
//   $10 RMCR   bit3-2 CC (clock source), bit1-0 SS (rate: E/16, E/128,
//              E/1024, E/4096). CC=11 (external clock on P22) gets no
//              clock here: nothing on the HX-20 drives it.
//   $11 TRCSR  bit7 RDRF, bit6 ORFE, bit5 TDRE (read only)
//              bit4 RIE, bit3 RE, bit2 TIE, bit1 TE, bit0 WU
//   $12 RDR    receive data
//   $13 TDR    transmit data
//
// Flags clear like the hardware: read TRCSR with the flag set, then
//   RDRF, ORFE: read RDR;   TDRE: write TDR.
// A TDR write without that TRCSR read loads TDR but leaves TDRE set, so the
// byte is not sent (as on the chip).
//
// Transmitter: clocked by the free-running bit-rate prescaler. Setting TE
// sends a preamble of ten 1 bits; then at each bit time with TDRE clear,
// TDR moves to the shift register (TDRE set again) and the frame goes out.
// Receiver: waits for the line to be high, then for a falling edge; it
// samples each bit in its middle at E-cycle resolution. A complete frame
// with RDRF still set, or with a 0 stop bit, sets ORFE (RDR keeps the old
// byte on overrun). WU: the receiver ignores the line until it has been
// high for ten bit times, then clears WU.
module hd6301_sci (
    input  wire        clk,
    input  wire        reset,
    input  wire        e_ce,
    input  wire        bus_ce,
    input  wire [15:0] addr,
    input  wire        rw,
    input  wire [7:0]  wdata,
    output wire        sel,        // addr is an SCI register ($10-$13)
    output reg  [7:0]  rdata,
    input  wire        rxd,        // P23 line level
    output wire        txd,        // P24 line level (1 while TE is clear)
    output wire        irq,        // RIE & (RDRF | ORFE)  |  TIE & TDRE
    output wire        te          // transmitter enabled (P24 is TxD)
);
    reg [3:0]  rmcr;
    reg        rdrf, orfe, tdre;
    reg [4:0]  ctrl;               // RIE RE TIE TE WU
    reg [7:0]  rdr, tdr;
    reg        rdrf_armed, orfe_armed, tdre_armed;

    assign sel = (addr[15:4] == 12'h001) && (addr[3:2] == 2'b00);
    wire rie = ctrl[4], re = ctrl[3], tie = ctrl[2], wu = ctrl[0];
    assign te  = ctrl[1];
    assign irq = (rie & (rdrf | orfe)) | (tie & tdre);

    wire [7:0] trcsr = {rdrf, orfe, tdre, ctrl};

    always @(*) begin
        case (addr[1:0])
            2'd0: rdata = {4'h0, rmcr};
            2'd1: rdata = trcsr;
            2'd2: rdata = rdr;
            default: rdata = tdr;
        endcase
    end

    wire acc = bus_ce && sel;
    wire rd  = acc && rw;
    wire wr  = acc && !rw;

    // Bit time in E cycles, and whether the internal clock runs.
    reg [11:0] bit_last;           // bit time - 1
    always @(*) begin
        case (rmcr[1:0])
            2'd0: bit_last = 12'd15;
            2'd1: bit_last = 12'd127;
            2'd2: bit_last = 12'd1023;
            default: bit_last = 12'd4095;
        endcase
    end
    wire clk_int = (rmcr[3:2] != 2'b11);

    // Free-running bit-rate prescaler for the transmitter.
    reg [11:0] pre;
    wire       tx_tick = e_ce && clk_int && (pre == bit_last);

    // Transmitter.
    reg        tx_line;
    reg        tx_pre;             // sending the preamble
    reg [3:0]  tx_bit;             // preamble count, or 0 start .. 9 stop
    reg        tx_busy;
    reg [7:0]  tsr;
    reg        te_q;
    assign txd = te ? tx_line : 1'b1;

    // Receiver.
    reg        rx_s, rx_q;         // synchronised line
    reg        rx_armed;           // line seen high since the last frame
    reg        rx_busy;
    reg [3:0]  rx_bit;             // 0 start, 1..8 data, 9 stop
    reg [11:0] rx_cnt;
    reg [7:0]  rsr;
    reg [15:0] wu_cnt;             // E cycles of continuous 1s for WU

    always @(posedge clk) begin
        if (reset) begin
            rmcr <= 4'd0;
            rdrf <= 1'b0; orfe <= 1'b0; tdre <= 1'b1;
            ctrl <= 5'd0;
            rdr <= 8'h00; tdr <= 8'h00;
            rdrf_armed <= 1'b0; orfe_armed <= 1'b0; tdre_armed <= 1'b0;
            pre <= 12'd0;
            tx_line <= 1'b1; tx_pre <= 1'b0; tx_bit <= 4'd0; tx_busy <= 1'b0;
            tsr <= 8'h00; te_q <= 1'b0;
            rx_s <= 1'b1; rx_q <= 1'b1; rx_armed <= 1'b0; rx_busy <= 1'b0;
            rx_bit <= 4'd0; rx_cnt <= 12'd0; rsr <= 8'h00; wu_cnt <= 16'd0;
        end else begin
            rx_s <= rxd;
            rx_q <= rx_s;

            // ---- Register reads (before the receiver, so a byte that
            // completes in the same clock as an RDR read keeps RDRF) ----
            if (rd) begin
                case (addr[1:0])
                    2'd1: begin
                        rdrf_armed <= rdrf;
                        orfe_armed <= orfe;
                        tdre_armed <= tdre;
                    end
                    2'd2: begin
                        if (rdrf_armed) begin rdrf <= 1'b0; rdrf_armed <= 1'b0; end
                        if (orfe_armed) begin orfe <= 1'b0; orfe_armed <= 1'b0; end
                    end
                    default: ;
                endcase
            end

            if (e_ce) pre <= (pre >= bit_last) ? 12'd0 : pre + 12'd1;

            // ---- Transmitter ----
            te_q <= te;
            if (te && !te_q) begin
                tx_pre <= 1'b1;
                tx_bit <= 4'd0;
                tx_busy <= 1'b0;
                tx_line <= 1'b1;
            end else if (!te) begin
                tx_pre <= 1'b0;
                tx_busy <= 1'b0;
                tx_line <= 1'b1;
            end else if (tx_tick) begin
                if (tx_pre) begin
                    tx_line <= 1'b1;
                    if (tx_bit == 4'd9) begin
                        tx_pre <= 1'b0;
                        tx_bit <= 4'd0;
                    end else begin
                        tx_bit <= tx_bit + 4'd1;
                    end
                end else if (!tx_busy) begin
                    if (!tdre) begin
                        tsr <= tdr;
                        tdre <= 1'b1;
                        tx_line <= 1'b0;         // start bit
                        tx_busy <= 1'b1;
                        tx_bit <= 4'd1;
                    end else begin
                        tx_line <= 1'b1;
                    end
                end else if (tx_bit == 4'd9) begin
                    tx_line <= 1'b1;             // stop bit
                    tx_busy <= 1'b0;
                    tx_bit <= 4'd0;
                end else begin
                    tx_line <= tsr[0];
                    tsr <= {1'b0, tsr[7:1]};
                    tx_bit <= tx_bit + 4'd1;
                end
            end

            // ---- Receiver ----
            if (!re || !clk_int) begin
                rx_busy <= 1'b0;
                rx_armed <= 1'b0;
                wu_cnt <= 16'd0;
            end else if (e_ce) begin
                if (wu) begin
                    rx_busy <= 1'b0;
                    rx_armed <= 1'b0;
                    if (!rx_q) begin
                        wu_cnt <= 16'd0;
                    end else if (wu_cnt == ({4'd0, bit_last} + 16'd1) * 16'd10 - 16'd1) begin
                        wu_cnt <= 16'd0;
                        ctrl[0] <= 1'b0;
                    end else begin
                        wu_cnt <= wu_cnt + 16'd1;
                    end
                end else if (!rx_busy) begin
                    if (rx_q) begin
                        rx_armed <= 1'b1;
                    end else if (rx_armed) begin
                        // Falling edge: the start bit's middle is half a bit on.
                        rx_busy <= 1'b1;
                        rx_bit <= 4'd0;
                        rx_cnt <= {1'b0, bit_last[11:1]};
                    end
                end else if (rx_cnt != 12'd0) begin
                    rx_cnt <= rx_cnt - 12'd1;
                end else begin
                    rx_cnt <= bit_last;
                    if (rx_bit == 4'd0) begin
                        if (rx_q) begin
                            rx_busy <= 1'b0;     // glitch, not a start bit
                        end else begin
                            rx_bit <= 4'd1;
                        end
                    end else if (rx_bit != 4'd9) begin
                        rsr <= {rx_q, rsr[7:1]};
                        rx_bit <= rx_bit + 4'd1;
                    end else begin
                        rx_busy <= 1'b0;
                        rx_armed <= rx_q;
                        if (!rx_q || rdrf) begin
                            orfe <= 1'b1;        // framing error or overrun
                        end else begin
                            rdr <= rsr;
                            rdrf <= 1'b1;
                        end
                    end
                end
            end

            // ---- Register writes ----
            if (wr) begin
                case (addr[1:0])
                    2'd0: rmcr <= wdata[3:0];
                    2'd1: ctrl <= wdata[4:0];
                    2'd3: begin
                        tdr <= wdata;
                        if (tdre_armed) begin tdre <= 1'b0; tdre_armed <= 1'b0; end
                    end
                    default: ;
                endcase
            end
        end
    end
endmodule
