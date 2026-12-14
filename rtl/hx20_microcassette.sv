// HX-20 internal microcassette (CAS0:) controller and drive mechanism.
//
// The slave MCU talks to the microcassette controller over port 4:
//   P42 power, P43 command data, P44 command clock (8-bit, MSB first)
//   P40 in : tape running
//   P46 in : multiplexed by P44 -- P44=1: HSW (low while acknowledging a
//            command), P44=0: CNT (toggles while the tape moves)
// and the master MCU sees the count signal on P17 (MI1).
// Recording data leaves the slave on P21 (output compare level) and comes
// back on P20; this module only runs the mechanism.  The audio itself is
// handled by a hx20_tape_player instance (`deck_*` ports): it plays/records
// while the drive is in PLAY/RECORD and is wound while in REW/FF.
//
// Behaviour follows the ts-hx20 emulator's MicrocassetteDrive.  CNT stops
// when the tape hits either end; the firmware's rewind loop relies on that.
module hx20_microcassette (
    input  wire        clk,
    input  wire        reset,
    input  wire        active,       // a CAS0 image is mounted

    // slave MCU side
    input  wire [15:0] slave_cycles, // free-running slave E-cycle count
    input  wire [7:0]  p4_out,       // slave port 4 data register
    output wire        p40,
    output wire        p46,
    output wire        mi1,          // to master P17

    // tape deck side
    input  wire        deck_at_bot,
    input  wire        deck_at_eot,
    input  wire        deck_inserted,
    input  wire [16:0] deck_rate,
    output reg         deck_step,    // toggles once per sample period
    output wire        deck_motor,   // play/record: consume samples
    output wire        deck_rec,     // record mode
    output reg         deck_wind_back,
    output reg         deck_wind_fwd,
    output reg         deck_rewind,  // to the beginning
    output wire [2:0]  state_dbg
);
    localparam [2:0] D_IDLE = 3'd0, D_PLAY = 3'd1, D_REC = 3'd2,
                     D_REW  = 3'd3, D_FF   = 3'd4;

    // Count toggle periods in slave cycles (614.4 kHz E clock).  Play is
    // slow (as ts-hx20, 10x real) so the BASIC tape counter moves sensibly.
    // Each toggle is one TAPCNT step and must stand for the same length of
    // tape in every mode: play moves 1 s of tape per 614400 cycles, winding
    // 1 s per WIND_TICK cycles, so CNT_FAST = CNT_SLOW * WIND_TICK / 614400.
    // Otherwise a counted WIND reaches the tape start before TAPCNT hits 0.
    localparam [19:0] CNT_SLOW = 20'd218450;
    localparam [19:0] CNT_FAST = 20'd10923;
    localparam [15:0] ACK_LEN  = 16'd5000;
    // Command framing.  The firmware's send loop (FBFA..FC07) clears then
    // raises P44 within ~16 cycles and sends a bit every ~10-16 cycles.
    // Other routines also raise P44 (e.g. FC37 in the controller check),
    // possibly long after a stray "all clear" write, and those rises
    // must not count as bits.  A long pause starts a new command.
    localparam [15:0] ARM_WINDOW = 16'd48;
    localparam [15:0] BIT_GAP    = 16'd200;
    // Winding speed: one 1-second deck seek every WIND_TICK slave cycles
    // (614400/30720 = 20x real time).
    localparam [19:0] WIND_TICK = 20'd30720;

    reg  [2:0]  dstate;
    reg  [15:0] cyc_prev;
    reg  [15:0] ack_ctr;
    reg  [19:0] cnt_ctr;
    reg  [19:0] cnt_period;
    reg  [19:0] wind_ctr;
    reg         cnt_lvl;
    reg  [7:0]  p4_prev;
    reg         armed;
    reg         last_p44;
    // Slave cycles since the last arm (AIM #$E3) and the last counted bit,
    // saturating so long pauses never wrap around to look short.
    reg  [8:0]  arm_age = 9'd511;
    reg  [8:0]  bit_age = 9'd511;
    reg  [2:0]  nbits;
    reg  [7:0]  shreg;
    reg  [20:0] step_acc = 21'd0;
    initial deck_step = 1'b0;

    wire        motor_on = (dstate != D_IDLE);
    // tape stopped at an end: no count pulses
    wire        stalled  = ((dstate == D_REW) && deck_at_bot) ||
                           ((dstate == D_FF || dstate == D_PLAY || dstate == D_REC) && deck_at_eot);
    wire [15:0] cyc_d    = slave_cycles - cyc_prev;

    assign p40        = motor_on;
    assign p46        = p4_out[4] ? (ack_ctr == 16'd0)
                                  : (motor_on ? cnt_lvl : 1'b1);
    assign mi1        = motor_on ? cnt_lvl : 1'b1;
    assign deck_motor = (dstate == D_PLAY) || (dstate == D_REC);
    assign deck_rec   = (dstate == D_REC);
    assign state_dbg  = dstate;

    always @(posedge clk) begin
        cyc_prev       <= slave_cycles;
        p4_prev        <= p4_out;
        deck_wind_back <= 1'b0;
        deck_wind_fwd  <= 1'b0;
        deck_rewind    <= 1'b0;

        // sample clock for the deck: rate/614400 per slave cycle
        if (deck_motor && deck_inserted && (cyc_d != 16'd0)) begin
            if (step_acc + deck_rate * cyc_d[3:0] >= 21'd614400) begin
                step_acc  <= step_acc + deck_rate * cyc_d[3:0] - 21'd614400;
                deck_step <= ~deck_step;
            end else begin
                step_acc <= step_acc + deck_rate * cyc_d[3:0];
            end
        end

        if (reset || !active) begin
            step_acc   <= 21'd0;
            dstate     <= D_IDLE;
            ack_ctr    <= 16'd0;
            cnt_ctr    <= 20'd0;
            cnt_period <= CNT_SLOW;
            wind_ctr   <= 20'd0;
            cnt_lvl    <= 1'b1;
            armed      <= 1'b0;
            last_p44   <= 1'b1;
            nbits      <= 3'd0;
            shreg      <= 8'd0;
        end else begin
            // ---------------- timers ----------------
            arm_age <= ({1'b0, arm_age} + {1'b0, cyc_d[8:0]} > 10'd511 || cyc_d[15:9] != 7'd0)
                       ? 9'd511 : arm_age + cyc_d[8:0];
            bit_age <= ({1'b0, bit_age} + {1'b0, cyc_d[8:0]} > 10'd511 || cyc_d[15:9] != 7'd0)
                       ? 9'd511 : bit_age + cyc_d[8:0];
            if (ack_ctr != 16'd0)
                ack_ctr <= (ack_ctr > cyc_d) ? ack_ctr - cyc_d : 16'd0;
            if (motor_on && !stalled) begin
                if (cnt_ctr + {4'd0, cyc_d} >= cnt_period) begin
                    cnt_ctr <= cnt_ctr + {4'd0, cyc_d} - cnt_period;
                    cnt_lvl <= ~cnt_lvl;
                end else begin
                    cnt_ctr <= cnt_ctr + {4'd0, cyc_d};
                end
            end
            if ((dstate == D_REW || dstate == D_FF) && !stalled) begin
                if (wind_ctr + {4'd0, cyc_d} >= WIND_TICK) begin
                    wind_ctr <= wind_ctr + {4'd0, cyc_d} - WIND_TICK;
                    if (dstate == D_REW) deck_wind_back <= 1'b1;
                    else                 deck_wind_fwd  <= 1'b1;
                end else begin
                    wind_ctr <= wind_ctr + {4'd0, cyc_d};
                end
            end

            // ---------------- command bit-bang ----------------
            // Each bit: AIM #$E3,PORT4 (P42/P43/P44 low, from P44 high) then
            // OIM #$10,PORT4 (P44 rising, P43 = data).  Only P44 rises that
            // follow that clear pattern count as bits.
            if (p4_out != p4_prev) begin
                if (((p4_out & 8'h1C) == 8'h00) && last_p44) begin
                    armed    <= 1'b1;
                    last_p44 <= 1'b0;
                    arm_age  <= 9'd0;
`ifndef SYNTHESIS
                    if ($test$plusargs("TRACE_CAS0_BITS"))
                        $display("CAS0ARM p4=%02h prev=%02h nbits=%0d cyc=%0d time=%0t", p4_out, p4_prev, nbits, slave_cycles, $time);
`endif
                end else if (p4_out[4] && !last_p44 && armed &&
                             ({7'd0, arm_age} > ARM_WINDOW)) begin
                    // stray P44 rise, not from the send loop: ignore
                    armed    <= 1'b0;
                    last_p44 <= 1'b1;
`ifndef SYNTHESIS
                    if ($test$plusargs("TRACE_CAS0_BITS"))
                        $display("CAS0STRAY p4=%02h armed %0d cycles ago time=%0t", p4_out, arm_age, $time);
`endif
                end else if (p4_out[4] && !last_p44 && armed) begin : cmd_bit
                    reg [2:0] nb;
                    nb = ({7'd0, bit_age} > BIT_GAP) ? 3'd0 : nbits;
                    armed    <= 1'b0;
                    last_p44 <= 1'b1;
                    bit_age  <= 9'd0;
                    shreg    <= {shreg[6:0], p4_out[3]};
                    nbits    <= nb + 3'd1;
`ifndef SYNTHESIS
                    if ($test$plusargs("TRACE_CAS0_BITS"))
                        $display("CAS0BIT n=%0d d=%0d p4=%02h prev=%02h acc=%02h cyc=%0d time=%0t",
                                 nb, p4_out[3], p4_out, p4_prev, {shreg[6:0], p4_out[3]}, slave_cycles, $time);
`endif
                    if (nb == 3'd7) begin
                        // complete command byte: {shreg[6:0], p4_out[3]}
                        ack_ctr  <= ACK_LEN;
                        cnt_ctr  <= 20'd0;
                        wind_ctr <= 20'd0;
                        case ({shreg[6:0], p4_out[3]})
                            8'h00, 8'h18: begin                   // stop
                                dstate  <= D_IDLE;
                                cnt_lvl <= 1'b1;
                            end
                            8'h01: begin                          // play
                                dstate     <= D_PLAY;
                                cnt_period <= CNT_SLOW;
                            end
                            8'h81: begin                          // record
                                dstate     <= D_REC;
                                cnt_period <= CNT_SLOW;
                            end
                            8'h0A, 8'h88: begin                   // rewind (counted / to start)
                                dstate     <= D_REW;
                                cnt_period <= CNT_FAST;
                            end
                            8'h11, 8'h84: begin                   // forward (counted / fast forward)
                                dstate     <= D_FF;
                                cnt_period <= CNT_FAST;
                            end
                            default: ;                            // acknowledged only
                        endcase
                    end
                end
            end
        end
    end
endmodule
