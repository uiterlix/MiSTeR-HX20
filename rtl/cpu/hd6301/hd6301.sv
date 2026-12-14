// HD6301 single-chip microcomputer: the CPU core with its on-chip timer
// and SCI. Reads of the timer and SCI registers are served here; all other
// addresses go to the bus.
module hd6301 #(
    parameter        ENABLE_EXT_IRQ = 1'b1
)
(
    input  wire        clk,
    input  wire        bus_ce,    // one per E cycle, one clk after e_ce: the
                                  // bus cycle's side effects
    input  wire        e_ce,      // one pulse per real E cycle
    input  wire        reset,
    output wire [15:0] addr,
    output wire [7:0]  data_out,
    input  wire [7:0]  data_in,
    output wire        rw,
    input  wire        rxd,       // SCI receive line (P23)
    output wire        txd,       // SCI transmit line (P24)
    input  wire        icp,       // timer input capture pin
    output wire        tout,      // timer output compare pin level
    output wire        tout_strobe,
    output wire [15:0] frc_dbg,
    input  wire        irq,
    input  wire        nmi,
    output wire [15:0] pc_dbg,
    output wire [5:0]  state_dbg,
    output wire [7:0]  ccr_dbg,
    output wire [15:0] sp_dbg,
    output wire [7:0]  a_dbg,
    output wire [7:0]  b_dbg,
    output wire [15:0] x_dbg,
    output wire        sleep     // in SLP or WAI
);


    // On-chip timer ($08-$0E): counts real E cycles and serves its own reads.
    wire [7:0] timer_rdata;
    wire       timer_sel;
    wire       irq_icf, irq_ocf, irq_tof;
    hd6301_timer timer (
        .clk(clk),
        .reset(reset),
        .e_ce(e_ce),
        .bus_ce(bus_ce),
        .addr(addr),
        .rw(rw),
        .wdata(data_out),
        .sel(timer_sel),
        .rdata(timer_rdata),
        .icp(icp),
        .irq_icf(irq_icf),
        .irq_ocf(irq_ocf),
        .irq_tof(irq_tof),
        .tout(tout),
        .tout_strobe(tout_strobe),
        .frc_dbg(frc_dbg)
    );
    // On-chip SCI ($10-$13): runs on E cycles and serves its own reads.
    wire [7:0] sci_rdata;
    wire       sci_sel;
    wire       irq_sci;
    hd6301_sci sci (
        .clk(clk),
        .reset(reset),
        .e_ce(e_ce),
        .bus_ce(bus_ce),
        .addr(addr),
        .rw(rw),
        .wdata(data_out),
        .sel(sci_sel),
        .rdata(sci_rdata),
        .rxd(rxd),
        .txd(txd),
        .irq(irq_sci),
        .te()
    );
    wire [7:0] core_data_in = timer_sel ? timer_rdata :
                              sci_sel   ? sci_rdata   : data_in;

    // HD6301 core with the chip's cycle-by-cycle bus timing: one bus cycle
    // per E cycle (e_ce), addr/rw/data held for the whole cycle.
    hd6301_cyc #(
        .ENABLE_EXT_IRQ(ENABLE_EXT_IRQ)
    ) cpu_core (
        .clk(clk),
        .e_ce(e_ce),
        .mid_ce(bus_ce),
        .reset(reset),
        .addr(addr),
        .data_in(core_data_in),
        .data_out(data_out),
        .rw(rw),
        .irq_sci(irq_sci),
        .irq_icf(irq_icf),
        .irq_ocf(irq_ocf),
        .irq_tof(irq_tof),
        .irq(irq),
        .nmi(nmi),
        .pc_dbg(pc_dbg),
        .state_dbg(state_dbg),
        .ccr_dbg(ccr_dbg),
        .sp_dbg(sp_dbg),
        .a_dbg(a_dbg),
        .b_dbg(b_dbg),
        .x_dbg(x_dbg),
        .wai_dbg(sleep),
        .boundary_dbg()
    );
endmodule
