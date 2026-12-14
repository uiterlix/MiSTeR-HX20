// HD6301 on-chip 16-bit timer: free-running counter (FRC), output compare
// (OCR), input capture (ICR) and the timer control/status register (TCSR).
//
// The counter counts real E cycles (e_ce, 614.4 kHz on the HX-20), also while
// the CPU sleeps in SLP or WAI. Register side effects follow the CPU's bus
// accesses (bus_ce marks one access of the address and rw shown).
//
//   $08 TCSR  bit7 ICF, bit6 OCF, bit5 TOF (read only)
//             bit4 EICI, bit3 EOCI, bit2 ETOI, bit1 IEDG, bit0 OLVL
//   $09/$0A FRC  reading $09 latches the low byte for the following $0A read
//                (the CPU's read data follows its bus access by a few clocks,
//                so $09 returns the high byte captured with that latch);
//                a write to $09 presets the counter to $FFF8
//   $0B/$0C OCR  (reset $FFFF)
//   $0D/$0E ICR
//
// Flags clear like the hardware: read TCSR with the flag set, then
//   TOF: read FRC ($09);  OCF: write OCR ($0B or $0C);  ICF: read ICR ($0D).
module hd6301_timer (
    input  wire        clk,
    input  wire        reset,
    input  wire        e_ce,
    input  wire        bus_ce,
    input  wire [15:0] addr,
    input  wire        rw,
    input  wire [7:0]  wdata,
    output wire        sel,        // addr is a timer register ($08-$0E)
    output reg  [7:0]  rdata,
    input  wire        icp,        // input capture pin
    output wire        irq_icf,
    output wire        irq_ocf,
    output wire        irq_tof,
    output reg         tout,       // output compare pin level (OLVL on match)
    output reg         tout_strobe,// one clk: a compare match updated tout
    output wire [15:0] frc_dbg
);
    reg [15:0] frc;
    reg [15:0] ocr;
    reg [15:0] icr;
    reg [7:0]  frc_hi_snap;        // $09 as seen by the access in progress
    reg [7:0]  frc_lo_latch;
    reg [4:0]  ctrl;               // EICI EOCI ETOI IEDG OLVL
    reg        icf, ocf, tof;
    reg        icf_armed, ocf_armed, tof_armed;
    reg        icp_q;

    assign frc_dbg = frc;
    assign sel = (addr[15:4] == 12'h000) && (addr[3:0] >= 4'h8) && (addr[3:0] <= 4'hE);
    assign irq_icf = icf & ctrl[4];
    assign irq_ocf = ocf & ctrl[3];
    assign irq_tof = tof & ctrl[2];

    wire [7:0] tcsr = {icf, ocf, tof, ctrl};

    always @(*) begin
        case (addr[3:0])
            4'h8: rdata = tcsr;
            4'h9: rdata = frc_hi_snap;
            4'hA: rdata = frc_lo_latch;
            4'hB: rdata = ocr[15:8];
            4'hC: rdata = ocr[7:0];
            4'hD: rdata = icr[15:8];
            4'hE: rdata = icr[7:0];
            default: rdata = 8'hFF;
        endcase
    end

    wire acc     = bus_ce && sel;
    wire rd      = acc && rw;
    wire wr      = acc && !rw;

    always @(posedge clk) begin
        if (reset) begin
            frc <= 16'h0000;
            ocr <= 16'hFFFF;
            icr <= 16'h0000;
            frc_hi_snap <= 8'h00;
            frc_lo_latch <= 8'h00;
            ctrl <= 5'd0;
            icf <= 1'b0; ocf <= 1'b0; tof <= 1'b0;
            icf_armed <= 1'b0; ocf_armed <= 1'b0; tof_armed <= 1'b0;
            icp_q <= 1'b0;
            tout <= 1'b0;
            tout_strobe <= 1'b0;
        end else begin
            tout_strobe <= 1'b0;

            // Counter, overflow and compare: once per E cycle.
            if (e_ce) begin
                frc <= frc + 16'd1;
                if (frc == 16'hFFFF) tof <= 1'b1;
                if (frc + 16'd1 == ocr) begin
                    ocf <= 1'b1;
                    tout <= ctrl[0];
                    tout_strobe <= 1'b1;
                end
            end

            // Input capture: the edge selected by IEDG (0 falling, 1 rising).
            // The pin is sampled once per E cycle, as the chip synchronises
            // it to its clock: ICF then only changes on E-cycle boundaries,
            // like OCF and TOF, so a TCSR read sees the same flags it arms
            // for clearing (a capture inside the cycle used to show ICF=1
            // to the CPU but leave it unarmed, so the ICR read did not
            // clear it and the next poll measured a zero-width pulse).
            if (e_ce) begin
                icp_q <= icp;
                if ((icp != icp_q) && (icp == ctrl[1])) begin
                    icf <= 1'b1;
                    icr <= frc;
                end
            end

            // Register reads.
            if (rd) begin
                case (addr[3:0])
                    4'h8: begin
                        icf_armed <= icf;
                        ocf_armed <= ocf;
                        tof_armed <= tof;
                    end
                    4'h9: begin
                        // The CPU samples its read data a few clocks after the
                        // access starts: serve the high byte from the same
                        // instant as the latched low byte.
                        frc_hi_snap  <= frc[15:8];
                        frc_lo_latch <= frc[7:0];
                        if (tof_armed) begin tof <= 1'b0; tof_armed <= 1'b0; end
                    end
                    4'hD: begin
                        if (icf_armed) begin icf <= 1'b0; icf_armed <= 1'b0; end
                    end
                    default: ;
                endcase
            end

            // Register writes.
            if (wr) begin
                case (addr[3:0])
                    4'h8: ctrl <= wdata[4:0];
                    4'h9: frc <= 16'hFFF8;
                    4'hB: begin
                        ocr[15:8] <= wdata;
                        if (ocf_armed) begin ocf <= 1'b0; ocf_armed <= 1'b0; end
                    end
                    4'hC: begin
                        ocr[7:0] <= wdata;
                        if (ocf_armed) begin ocf <= 1'b0; ocf_armed <= 1'b0; end
                    end
                    default: ;
                endcase
            end
        end
    end
endmodule
