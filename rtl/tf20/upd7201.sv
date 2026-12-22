// One channel of the uPD7201 serial controller, as far as the TF-20 uses it:
// asynchronous, x16 clock, 8 data bits, no parity, one stop bit, polled.
//
// The TF-20 programs nothing else (WR1 = 00, WR3 = C1, WR4 = 44, WR5 = 68)
// and leaves the interrupt output unconnected. The other modes, the modem
// interrupts and vectors are not here; the registers that select them can be
// written and have no effect.
module upd7201_channel (
    input  wire       clk,
    input  wire       reset,
    input  wire       ce_16x,       // the TxC/RxC clock

    input  wire       cd,           // 1: control/status, 0: data
    input  wire       rd,           // one clock, at the end of a read
    input  wire       wr,           // one clock
    input  wire [7:0] din,
    output reg  [7:0] dout,

    input  wire       rxd,
    output reg        txd
);
    reg  [2:0] ptr;                 // register pointer of WR0
    reg        rx_en, tx_en;
    wire       chan_reset = wr && cd && (ptr == 3'd0) && (din[5:3] == 3'b011);
    wire       err_reset  = wr && cd && (ptr == 3'd0) && (din[5:3] == 3'b110);

    // ------------------------------------------------------------ receiver
    // Three characters deep, plus the shift register.
    reg  [1:0] rx_sync;
    reg        rx_busy, rx_armed;
    reg  [3:0] rx_cnt, rx_bit;
    reg  [7:0] rx_sr;
    reg  [8:0] fifo [0:2];          // framing error, character
    reg  [1:0] fifo_n;
    reg        overrun;
    wire       pop = rd && !cd && (fifo_n != 2'd0);

    always @(posedge clk) begin : rx
        reg       push;
        reg [1:0] n;
        push = 1'b0;
        rx_sync <= {rx_sync[0], rxd};
        if (reset || chan_reset) begin
            rx_sync <= 2'b11; rx_busy <= 1'b0; rx_armed <= 1'b0;
            rx_cnt <= 4'd0; rx_bit <= 4'd0; rx_sr <= 8'd0;
            fifo_n <= 2'd0; overrun <= 1'b0;
        end else begin
            if (!rx_en) begin
                rx_busy  <= 1'b0;
                rx_armed <= 1'b0;
            end else if (ce_16x) begin
                if (!rx_busy) begin
                    if (rx_sync[1]) rx_armed <= 1'b1;
                    else if (rx_armed) begin
                        rx_busy <= 1'b1;
                        rx_bit  <= 4'd0;
                        rx_cnt  <= 4'd6;            // middle of the start bit
                    end
                end else if (rx_cnt != 4'd0) begin
                    rx_cnt <= rx_cnt - 4'd1;
                end else begin
                    rx_cnt <= 4'd15;
                    rx_bit <= rx_bit + 4'd1;
                    if (rx_bit == 4'd0) begin
                        if (rx_sync[1]) rx_busy <= 1'b0;    // no start bit
                    end else if (rx_bit != 4'd9) begin
                        rx_sr <= {rx_sync[1], rx_sr[7:1]};
                    end else begin
                        rx_busy  <= 1'b0;
                        rx_armed <= rx_sync[1];
                        push = 1'b1;
                    end
                end
            end
            n = fifo_n;
            if (pop) begin
                fifo[0] <= fifo[1];
                fifo[1] <= fifo[2];
                n = n - 2'd1;
            end
            if (push) begin
                if (n == 2'd3) begin
                    // Full: the new character replaces the last one.
                    fifo[2] <= {~rx_sync[1], rx_sr};
                    overrun <= 1'b1;
                end else begin
                    fifo[n] <= {~rx_sync[1], rx_sr};
                    n = n + 2'd1;
                end
            end
            fifo_n <= n;
            if (err_reset) overrun <= 1'b0;
        end
    end

    // --------------------------------------------------------- transmitter
    // A character waits in the buffer until the shift register is free.
    reg        buf_full, tx_busy;
    reg  [7:0] tx_buf;
    reg  [3:0] tx_cnt, tx_bit;
    reg  [8:0] tx_sr;
    always @(posedge clk) begin
        if (reset || chan_reset) begin
            txd <= 1'b1; buf_full <= 1'b0; tx_busy <= 1'b0;
            tx_buf <= 8'd0; tx_cnt <= 4'd0; tx_bit <= 4'd0; tx_sr <= 9'h1FF;
        end else begin
            if (ce_16x) begin
                if (tx_busy) begin
                    tx_cnt <= tx_cnt - 4'd1;
                    if (tx_cnt == 4'd0) begin
                        txd    <= tx_sr[0];
                        tx_sr  <= {1'b1, tx_sr[8:1]};
                        tx_bit <= tx_bit + 4'd1;
                        if (tx_bit == 4'd9) tx_busy <= 1'b0;
                    end
                end
                // The next character follows the stop bit without a gap.
                if (buf_full && tx_en && (!tx_busy || (tx_bit == 4'd9 && tx_cnt == 4'd0))) begin
                    buf_full <= 1'b0;
                    tx_busy  <= 1'b1;
                    txd      <= 1'b0;                   // start bit
                    tx_sr    <= {1'b1, tx_buf};
                    tx_bit   <= 4'd0;
                    tx_cnt   <= 4'd15;
                end
            end
            if (wr && !cd) begin
                tx_buf   <= din;
                buf_full <= 1'b1;
            end
        end
    end

    // ----------------------------------------------------------- registers
    always @(posedge clk) begin
        if (reset || chan_reset) begin
            ptr <= 3'd0; rx_en <= 1'b0; tx_en <= 1'b0;
        end else if (cd && (rd || wr)) begin
            // The pointer is for one access.
            ptr <= (wr && ptr == 3'd0) ? din[2:0] : 3'd0;
            if (wr && ptr == 3'd3) rx_en <= din[0];
            if (wr && ptr == 3'd5) tx_en <= din[3];
        end
    end

    always @(*) begin
        if (!cd) dout = fifo[0][7:0];
        else case (ptr)
            // RR0: DCD (grounded: active) in bit 3, transmitter empty in
            // bit 2, character received in bit 0.
            3'd0:    dout = {4'b0000, 1'b1, !buf_full, 1'b0, fifo_n != 2'd0};
            // RR1: framing error, overrun, all sent.
            3'd1:    dout = {1'b0, (fifo_n != 2'd0) & fifo[0][8], overrun, 4'b0000, !buf_full & !tx_busy};
            default: dout = 8'h00;
        endcase
    end
endmodule
