// EPSP device end: the link layer of a peripheral on the HX-20's high-speed
// serial port (38400 baud, 8N1). It receives one command at a time, hands
// it to the device logic, and returns the response.
//
// Protocol ("HC-20 protocol", Epson, 1982; checked against the HX-20 ROM's
// sender at $F028 and receiver at $F16A):
//
//   select    EOT P1 DID SID ENQ                              device: ACK
//   header    SOH FMT DID SID FNC SIZ HCS                     device: ACK/NAK
//   text      STX data(SIZ+1) ETX CKS                         device: ACK/NAK
//   response  (only if FNC bit 6 is 0) the master sends EOT; then the
//             device sends header and text the same way with FMT = 1 and DID
//             and SID swapped, the master answers each with ACK or NAK, and
//             the device ends with EOT.
//
// The bytes of a header or a text block, checksum included, add up to 0.
// A NAKed block is sent again without a new select. ENQ outside a block asks
// for the last answer again. A header equal to the previous one may be left
// out. Until it is selected the device does not drive the line, so several
// devices can share it (AND their txd outputs).
//
// The ROM sends $31 as P1 where Epson's text says $00 (select); only $80
// (polling, "not supported") is refused.
//
// The ACK for a text block is sent when the command has been carried out, so
// commands never overlap.
module epsp_device #(
    parameter [7:0] DEVICE_ID = 8'h30
) (
    input  wire        clk,
    input  wire        reset,
    input  wire        ce_16x,      // 16 x 38400 Hz = the HX-20's E clock rate
    input  wire        enable,      // 0: unplugged

    input  wire        rxd,         // from the master
    output reg         txd,         // to the master, 1 when idle

    output reg         cmd_valid,   // one clock: fnc, siz and data are valid
    output reg  [7:0]  cmd_fnc,
    output reg  [7:0]  cmd_siz,     // number of data bytes - 1
    output reg  [71:0] cmd_data,    // first nine data bytes, byte 0 in [7:0]
    input  wire        cmd_done,    // one clock, any time after cmd_valid
    // Response, read after cmd_done (only if cmd_fnc[6] = 0). resp_data must
    // follow resp_idx within 16 clocks.
    input  wire [7:0]  resp_siz,    // number of data bytes - 1
    output reg  [7:0]  resp_idx,
    input  wire [7:0]  resp_data
);
    localparam [7:0] SOH = 8'h01, STX = 8'h02, ETX = 8'h03, EOT = 8'h04,
                     ENQ = 8'h05, ACK = 8'h06, NAK = 8'h15;

    // ------------------------------------------------------------ receiver
    reg  [1:0] rx_sync;
    reg        rx_busy, rx_armed;
    reg  [3:0] rx_cnt, rx_bit;
    reg  [7:0] rx_sr;
    reg        rx_stb;              // one clock: rx_sr holds a new byte
    always @(posedge clk) begin
        rx_stb  <= 1'b0;
        rx_sync <= {rx_sync[0], rxd};
        if (reset || !enable) begin
            rx_sync  <= 2'b11;
            rx_busy  <= 1'b0;
            rx_armed <= 1'b0;
            rx_cnt   <= 4'd0;
            rx_bit   <= 4'd0;
            rx_sr    <= 8'd0;
        end else if (ce_16x) begin
            if (!rx_busy) begin
                if (rx_sync[1]) rx_armed <= 1'b1;
                else if (rx_armed) begin
                    rx_busy <= 1'b1;
                    rx_bit  <= 4'd0;
                    rx_cnt  <= 4'd6;        // middle of the start bit
                end
            end else if (rx_cnt != 4'd0) begin
                rx_cnt <= rx_cnt - 4'd1;
            end else begin
                rx_cnt <= 4'd15;
                rx_bit <= rx_bit + 4'd1;
                if (rx_bit == 4'd0) begin
                    if (rx_sync[1]) rx_busy <= 1'b0;    // glitch
                end else if (rx_bit != 4'd9) begin
                    rx_sr <= {rx_sync[1], rx_sr[7:1]};
                end else begin
                    rx_busy  <= 1'b0;
                    rx_armed <= rx_sync[1];
                    rx_stb   <= rx_sync[1];             // else framing error
                end
            end
        end
    end

    // --------------------------------------------------------- transmitter
    reg        tx_req;              // one clock: send tx_data
    reg  [7:0] tx_data;
    reg        tx_busy;
    reg  [3:0] tx_cnt, tx_bit;
    reg  [8:0] tx_sr;
    always @(posedge clk) begin
        if (reset || !enable) begin
            txd     <= 1'b1;
            tx_busy <= 1'b0;
            tx_cnt  <= 4'd0;
            tx_bit  <= 4'd0;
            tx_sr   <= 9'h1FF;
        end else if (tx_req) begin
            tx_busy <= 1'b1;
            tx_sr   <= {tx_data, 1'b0};
            tx_bit  <= 4'd0;
            tx_cnt  <= 4'd15;
            // One bit time of idle line first: the master has turned around.
        end else if (tx_busy && ce_16x) begin
            tx_cnt <= tx_cnt - 4'd1;
            if (tx_cnt == 4'd0) begin
                txd    <= tx_sr[0];
                tx_sr  <= {1'b1, tx_sr[8:1]};
                tx_bit <= tx_bit + 4'd1;
                if (tx_bit == 4'd10) tx_busy <= 1'b0;   // stop bit is out
            end
        end
    end

    // ---------------------------------------------------------- link layer
    typedef enum logic [3:0] {
        L_IDLE,         // not selected: wait for EOT
        L_SELECT,       // P1 DID SID ENQ
        L_BLOCK,        // selected: wait for SOH, STX, EOT or ENQ
        L_HEADER,
        L_TEXT,
        L_EXEC,         // command running
        L_RESP_EOT,     // wait for the master's EOT
        L_RESP_SEND,    // sending a response block
        L_RESP_ACK,     // wait for the master's ACK or NAK
        L_RESP_END      // sending the closing EOT
    } link_t;
    link_t      link;
    reg  [8:0]  cnt;
    reg  [7:0]  sum;
    reg  [7:0]  master_id;
    reg  [7:0]  last_reply;         // repeated on ENQ
    reg         etx_ok, hdr_ok, have_hdr, sel_ok;
    reg         resp_text;          // response block: 0 header, 1 text
    reg         tx_wait;            // tx_req given, tx_busy not yet seen
    // A block that stops half way is dropped after 100 ms (Epson's time-out).
    reg  [15:0] idle_cnt;
    wire        timeout = idle_cnt[15] & (&idle_cnt[14:12]);

    // Bytes of a response block, in order.
    reg  [7:0]  resp_byte;
    reg         resp_last;
    always @(*) begin
        resp_last = 1'b0;
        if (!resp_text) begin
            case (cnt[2:0])
                3'd0: resp_byte = SOH;
                3'd1: resp_byte = 8'h01;
                3'd2: resp_byte = master_id;
                3'd3: resp_byte = DEVICE_ID;
                3'd4: resp_byte = cmd_fnc;
                3'd5: resp_byte = resp_siz;
                default: begin resp_byte = 8'd0 - sum; resp_last = 1'b1; end
            endcase
        end else if (cnt == 9'd0) begin
            resp_byte = STX;
        end else if (cnt <= {1'b0, resp_siz} + 9'd1) begin
            resp_byte = resp_data;
        end else if (cnt == {1'b0, resp_siz} + 9'd2) begin
            resp_byte = ETX;
        end else begin
            resp_byte = 8'd0 - sum;
            resp_last = 1'b1;
        end
    end
    reg [3:0] settle;               // resp_data settling time

    task reply(input [7:0] b);
        begin
            tx_data    <= b;
            tx_req     <= 1'b1;
            last_reply <= b;
        end
    endtask

    wire [7:0] rx_sum = sum + rx_sr;

    always @(posedge clk) begin
        tx_req    <= 1'b0;
        cmd_valid <= 1'b0;
        if (reset || !enable) begin
            link <= L_IDLE;
            cnt <= 9'd0; sum <= 8'd0; master_id <= 8'd0; last_reply <= NAK;
            etx_ok <= 1'b0; hdr_ok <= 1'b0; have_hdr <= 1'b0; sel_ok <= 1'b0;
            resp_text <= 1'b0; resp_idx <= 8'd0; settle <= 4'd0;
            cmd_fnc <= 8'd0; cmd_siz <= 8'd0; cmd_data <= 72'd0;
            tx_data <= 8'd0; tx_wait <= 1'b0; idle_cnt <= 16'd0;
        end else begin
            tx_wait <= tx_req;
            if (rx_stb || tx_busy) idle_cnt <= 16'd0;
            else if (ce_16x && !timeout) idle_cnt <= idle_cnt + 16'd1;

            case (link)
                L_IDLE: if (rx_stb && rx_sr == EOT) begin
                    link <= L_SELECT;
                    cnt  <= 9'd0;
                end

                L_SELECT: if (rx_stb) begin
                    cnt <= cnt + 9'd1;
                    case (cnt[1:0])
                        2'd0: begin
                            sel_ok <= (rx_sr != 8'h80);
                            if (rx_sr == EOT) cnt <= 9'd0;
                        end
                        2'd1: if (rx_sr != DEVICE_ID) sel_ok <= 1'b0;
                        2'd2: master_id <= rx_sr;
                        default: begin
                            link <= L_IDLE;
                            if (sel_ok && rx_sr == ENQ) begin
                                link     <= L_BLOCK;
                                have_hdr <= 1'b0;
                                reply(ACK);
                            end
                        end
                    endcase
                end

                L_BLOCK: if (rx_stb) begin
                    cnt <= 9'd0;
                    sum <= rx_sr;
                    case (rx_sr)
                        SOH: begin link <= L_HEADER; hdr_ok <= 1'b1; have_hdr <= 1'b0; end
                        STX: if (have_hdr) link <= L_TEXT;
                        EOT: link <= L_SELECT;
                        ENQ: reply(last_reply);
                        default: ;
                    endcase
                end

                L_HEADER: if (rx_stb) begin
                    cnt <= cnt + 9'd1;
                    sum <= rx_sum;
                    case (cnt[2:0])
                        3'd0: if (rx_sr != 8'h00)     hdr_ok <= 1'b0;
                        3'd1: if (rx_sr != DEVICE_ID) hdr_ok <= 1'b0;
                        3'd2: if (rx_sr != master_id) hdr_ok <= 1'b0;
                        3'd3: cmd_fnc <= rx_sr;
                        3'd4: cmd_siz <= rx_sr;
                        default: begin
                            link     <= L_BLOCK;
                            have_hdr <= hdr_ok && (rx_sum == 8'd0);
                            reply((hdr_ok && (rx_sum == 8'd0)) ? ACK : NAK);
                        end
                    endcase
                end else if (timeout) link <= L_BLOCK;

                L_TEXT: if (rx_stb) begin
                    cnt <= cnt + 9'd1;
                    sum <= rx_sum;
                    if (cnt <= {1'b0, cmd_siz}) begin
                        if (cnt < 9'd9) cmd_data[{cnt[3:0], 3'b000} +: 8] <= rx_sr;
                    end else if (cnt == {1'b0, cmd_siz} + 9'd1) begin
                        etx_ok <= (rx_sr == ETX);
                    end else if (etx_ok && (rx_sum == 8'd0)) begin
                        link      <= L_EXEC;
                        cmd_valid <= 1'b1;
                    end else begin
                        link <= L_BLOCK;
                        reply(NAK);
                    end
                end else if (timeout) link <= L_BLOCK;

                L_EXEC: if (cmd_done) begin
                    reply(ACK);
                    link <= cmd_fnc[6] ? L_BLOCK : L_RESP_EOT;
                end

                L_RESP_EOT: if (rx_stb) begin
                    if (rx_sr == ENQ) reply(last_reply);
                    else if (rx_sr == EOT) begin
                        link      <= L_RESP_SEND;
                        resp_text <= 1'b0;
                        cnt       <= 9'd0;
                        sum       <= 8'd0;
                        settle    <= 4'd15;
                    end
                end

                L_RESP_SEND: begin
                    resp_idx <= cnt[7:0] - 8'd1;
                    if (settle != 4'd0) settle <= settle - 4'd1;
                    else if (!tx_busy && !tx_req && !tx_wait) begin
                        tx_data <= resp_byte;
                        tx_req  <= 1'b1;
                        sum     <= sum + resp_byte;
                        cnt     <= cnt + 9'd1;
                        settle  <= 4'd15;
                        if (resp_last) link <= L_RESP_ACK;
                    end
                end

                L_RESP_ACK: if (rx_stb) begin
                    cnt    <= 9'd0;
                    sum    <= 8'd0;
                    settle <= 4'd15;
                    case (rx_sr)
                        ACK: begin
                            resp_text <= 1'b1;
                            link <= resp_text ? L_RESP_END : L_RESP_SEND;
                        end
                        NAK: link <= L_RESP_SEND;
                        EOT: link <= L_SELECT;
                        default: ;
                    endcase
                end else if (timeout && !tx_busy) link <= L_IDLE;

                L_RESP_END: begin
                    tx_data <= EOT;
                    tx_req  <= 1'b1;
                    link    <= L_IDLE;
                end

                default: link <= L_IDLE;
            endcase
        end
    end
endmodule
