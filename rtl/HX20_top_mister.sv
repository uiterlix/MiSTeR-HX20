module HX20_top_mister (
    input  wire        clk,
    input  wire        reset,
    input  wire        cpu_reset_req,
    input  wire        boot_hold,
    input  wire [79:0] host_key_matrix,
    input  wire        host_keyboard_enable,
    input  wire [64:0] host_rtc,
    input  wire        exp_ram,      // 16 KB expansion RAM at $4000-$7FFF
    input  wire [14:0] bk_addr,      // battery-backed RAM file (hx20_backup)
    input  wire        bk_we,
    input  wire [7:0]  bk_wdata,
    output wire [7:0]  bk_rdata,
    input  wire        ioctl_download,
    input  wire [15:0] ioctl_index,
    input  wire        ioctl_wr,
    input  wire [26:0] ioctl_addr,
    input  wire [7:0]  ioctl_dout,
    // External cassette (CAS1:) tape deck interface (hx20_tape_player)
    input  wire        tape_mounted,
    input  wire        tape_inserted,
    input  wire        tape_level,
    input  wire [16:0] tape_rate,
    output wire        tape_step,
    output wire        tape_motor,
    output wire        tape_out,
    output wire        tape_out_en,
    input  wire        cas0_active,
    input  wire        cas0_p20,
    input  wire        cas0_p40,
    input  wire        cas0_p46,
    input  wire        cas0_mi1,
    output wire [15:0] slave_cycles,
    output wire [7:0]  slave_p4,
    output wire        slave_p21,
    input  wire [6:0]  lcd_pix_x,
    input  wire [5:0]  lcd_pix_y,
    output wire        lcd_pix_on,
    // High-speed serial connector (floppy unit, external display): 38400
    // baud, line level 1 = idle. ser_ce_16x is the E clock, 16 per bit.
    output wire        ser_txd,
    input  wire        ser_rxd,
    output wire        ser_ce_16x,
    output wire [15:0] cpu0_pc,
    output wire [5:0]  cpu0_state_dbg,
    output wire [7:0]  cpu0_ccr_dbg,



    output wire [15:0] cpu0_x_dbg,



    output wire [15:0] cpu1_pc,















    output wire [15:0] cpu0_addr,
    output wire [7:0]  cpu0_dout,

    output wire        cpu0_rw,









    output wire [7:0]  ksc_out,































    output wire        piezo_out






);
    wire [5:0] cpu1_state_dbg;


    // Run the emulated machine at a machine-rate enable while leaving the
    // surrounding FPGA fabric at 50 MHz.
    //
    // cpu_ce runs at 4x the HX-20's E clock (2.4576 MHz from 50 MHz); every
    // fourth one is e_ce, one real E cycle (614.4 kHz). The CPU cores do one
    // bus cycle per E cycle, as the HD6301 does: addr/rw/data change right
    // after e_ce and hold for the cycle; e_bus_ce, in the middle of the
    // cycle (second cpu_ce after e_ce, ~40 clocks either side), commits the
    // cycle's write or read side effect, and the read data is taken at the
    // next e_ce. So every CPU <-> memory path has at least one cpu_ce period
    // (the multicycle in sys_top.sdc). cpu_ce and its 1.2288 MHz half remain the time base of some
    // peripheral counters.
    localparam [31:0] CPU_CE_INC = 32'h0C95_39B9; // 2.4576 MHz from 50 MHz
    // +FAST_CPU_CE (simulation only, also in the FPGA-path build): a cpu_ce
    // every other clock, about 10x real speed.
`ifdef SYNTHESIS
`ifndef HX20_SYNTHSIM
`define HX20_NO_FAST_CE
`endif
`endif
`ifndef HX20_NO_FAST_CE
    // +FAST_UNTIL=<n>: fast only for the first n thousand clocks, then
    // real speed.
    integer fast_until_k = -1;
    longint sim_clks = 0;
    initial if (!$value$plusargs("FAST_UNTIL=%d", fast_until_k)) fast_until_k = -1;
    always @(posedge clk) sim_clks <= sim_clks + 1;
    wire fast_cpu_ce = $test$plusargs("FAST_CPU_CE") &&
                       ((fast_until_k < 0) || (sim_clks < longint'(fast_until_k) * 1000));
    wire [31:0] cpu_ce_inc_sel = fast_cpu_ce ? 32'h8000_0000 : CPU_CE_INC;
`else
    wire [31:0] cpu_ce_inc_sel = CPU_CE_INC;
`endif
`undef HX20_NO_FAST_CE

    // Keep CPU startup/reset sequencing aligned with simulation top by
    // default: both CPUs leave reset together unless explicitly held by
    // boot_hold/menu. The shared memory/bus fabric must stay alive during
    // boot_hold so ROM/cassette uploads can latch state before the CPUs run.
    reg  [2:0] reset_sync = 3'b111;
    reg  [2:0] bus_reset_sync = 3'b111;
    reg  [31:0] cpu_ce_accum = 32'd0;
    // Generate cpu_ce as a combinational enable derived from the current
    // accumulator value so it is stable before the clock edge. This avoids the
    // extra cycle of phase error you get when cpu_ce itself is registered.
    //
    // cpu_bus_ce is the 1-clk delayed version used for memory/peripheral
    // side-effects (writes, timer ticks, etc) so the CPUs have a full clk to
    // present stable addr/data/rw before the bus commits the cycle.
    wire        cpu_ce_raw;
    wire        cpu_ce;
    reg         cpu_bus_ce = 1'b0;
    reg  [15:0] cpu_ce_ctr = 16'h0000;
    // e_ce: one real E cycle (614.4 kHz). t2_bus_ce: 1.2288 MHz, aligned with
    // cpu_bus_ce, the time base of the memory module's peripheral counters.
    reg  [1:0]  ce_phase = 2'd0;
    wire        e_ce = cpu_ce && (ce_phase == 2'd3);
    reg         e_bus_ce = 1'b0;
    reg         t2_bus_ce = 1'b0;
    wire [32:0] cpu_ce_sum = {1'b0, cpu_ce_accum} + {1'b0, cpu_ce_inc_sel};
    assign cpu_ce_raw = cpu_ce_sum[32];
    assign cpu_ce = cpu_ce_raw;
    wire       reset_req = reset | boot_hold | cpu_reset_req;
    wire       bus_reset_req = reset | cpu_reset_req;
    wire       cpu_reset_global = reset_sync[0];
    wire       bus_reset_global = bus_reset_sync[0];
    wire       cpu0_reset = cpu_reset_global;

    always @(posedge clk) begin
        if (reset_req) begin
            reset_sync <= 3'b111;
        end else begin
            reset_sync <= {1'b0, reset_sync[2:1]};
        end
    end

    always @(posedge clk) begin
        if (bus_reset_req) begin
            bus_reset_sync <= 3'b111;
        end else begin
            bus_reset_sync <= {1'b0, bus_reset_sync[2:1]};
        end
    end

    always @(posedge clk) begin
        if (reset_req) begin
            cpu_ce_accum <= 32'd0;
            cpu_bus_ce <= 1'b0;
            ce_phase <= 2'd0;
            e_bus_ce <= 1'b0;
            t2_bus_ce <= 1'b0;
            cpu_ce_ctr <= 16'h0000;
        end else begin
            cpu_bus_ce <= cpu_ce;
            e_bus_ce <= cpu_ce && (ce_phase == 2'd1);
            t2_bus_ce <= cpu_ce && ce_phase[0];
            if (cpu_ce) ce_phase <= ce_phase + 2'd1;
            cpu_ce_accum <= cpu_ce_sum[31:0];
            if (cpu_ce) cpu_ce_ctr <= cpu_ce_ctr + 16'd1;
        end
    end

    wire [15:0] addr0;
    wire [15:0] addr1;
    wire [7:0]  dout0;
    wire [7:0]  dout1;
    wire [7:0]  din0;
    wire [7:0]  din1;
    wire        rw0;
    wire        rw1;
    wire        irq0;
    wire        irq1;
    // SCI link: master TxD (P24) to slave RxD (P23) and back, while master
    // P22 selects the slave. With P22 low the master talks to the high-speed
    // serial connector instead; the line that is not selected idles high.
    wire        txd0, txd1;
    wire        sci_route;
    wire        rxd0 = sci_route ? txd1 : ser_rxd;
    wire        rxd1 = sci_route ? txd0 : 1'b1;
    assign      ser_txd = sci_route ? 1'b1 : txd0;
    assign      ser_ce_16x = e_ce;
    wire        cpu0_sleep;
    wire        tout0, tout0_strobe;
    wire        tout1, tout1_strobe;
    wire [15:0] frc0_dbg, frc1_dbg;
    assign cpu0_addr = addr0;
    assign cpu0_dout = dout0;
    assign cpu0_rw = rw0;

    hd6301 cpu0 (
        .clk(clk),
        .bus_ce(e_bus_ce),
        .e_ce(e_ce),
        .reset(cpu0_reset),
        .addr(addr0),
        .data_out(dout0),
        .data_in(din0),
        .rw(rw0),
        .rxd(rxd0),
        .txd(txd0),
        .icp(1'b0),               // P20: not connected on the master
        .tout(tout0),
        .tout_strobe(tout0_strobe),
        .frc_dbg(frc0_dbg),
        .irq(irq0),
        .nmi(1'b0),
        .pc_dbg(cpu0_pc),
        .state_dbg(cpu0_state_dbg),
        .ccr_dbg(cpu0_ccr_dbg),
        .x_dbg(cpu0_x_dbg),
        .sleep(cpu0_sleep)
    );

    hd6301 #(
        .ENABLE_EXT_IRQ(1'b0)
    ) cpu1 (
        .clk(clk),
        .bus_ce(e_bus_ce),
        .e_ce(e_ce),
        .reset(cpu_reset_global),
        .addr(addr1),
        .data_out(dout1),
        .data_in(din1),
        .rw(rw1),
        .rxd(rxd1),
        .txd(txd1),
        .icp(cas0_p20),           // P20: microcassette read data
        .tout(tout1),
        .tout_strobe(tout1_strobe),
        .frc_dbg(frc1_dbg),
        .irq(irq1),
        .nmi(1'b0),
        .pc_dbg(cpu1_pc),
        .state_dbg(cpu1_state_dbg),
        .sleep()
    );

    hx20_dual_bus bus (
        .tape_mounted(tape_mounted),
        .tape_inserted(tape_inserted),
        .tape_level(tape_level),
        .tape_rate(tape_rate),
        .tape_step(tape_step),
        .tape_motor(tape_motor),
        .tape_out(tape_out),
        .tape_out_en(tape_out_en),
        .cas0_active(cas0_active),
        .cas0_p20(cas0_p20),
        .cas0_p40(cas0_p40),
        .cas0_p46(cas0_p46),
        .cas0_mi1(cas0_mi1),
        .slave_cycles(slave_cycles),
        .slave_p4(slave_p4),
        .slave_p21(slave_p21),
        .clk(clk),
        .cpu_ce(cpu_ce),
        .cpu_bus_ce(cpu_bus_ce),
        .e_bus_ce(e_bus_ce),
        .t2_bus_ce(t2_bus_ce),
        .reset(bus_reset_global),
        .addr0(addr0),
        .dout0(dout0),
        .din0(din0),
        .rw0(rw0),
        .cpu0_pc_dbg(cpu0_pc),
        .cpu0_x_dbg(cpu0_x_dbg),
        .cpu0_state_dbg(cpu0_state_dbg),
        .cpu0_ccr_dbg(cpu0_ccr_dbg),
        .addr1(addr1),
        .dout1(dout1),
        .din1(din1),
        .rw1(rw1),
        .cpu1_pc_dbg(cpu1_pc),
        .cpu1_state_dbg(cpu1_state_dbg),
        .irq_kb(irq0),
        .sci_route(sci_route),
        .tout0(tout0),
        .tout0_strobe(tout0_strobe),
        .tout1(tout1),
        .tout1_strobe(tout1_strobe),
        .host_key_matrix(host_key_matrix),
        .host_keyboard_enable(host_keyboard_enable),
        .host_rtc(host_rtc),
        .exp_ram(exp_ram),
        .bk_addr(bk_addr),
        .bk_we(bk_we),
        .bk_wdata(bk_wdata),
        .bk_rdata(bk_rdata),
        .ioctl_download(ioctl_download),
        .ioctl_index(ioctl_index),
        .ioctl_wr(ioctl_wr),
        .ioctl_addr(ioctl_addr),
        .ioctl_dout(ioctl_dout),
        .lcd_pix_x(lcd_pix_x),
        .lcd_pix_y(lcd_pix_y),
        .lcd_pix_on(lcd_pix_on),
        .dbg_ksc_out(ksc_out),
        .dbg_piezo_out(piezo_out)
    );

    // Per manual map, the slave CPU does not use the external IRQ vector path
    // (FFF8). Keep external IRQ disconnected and rely on SCI/timer sources.
    localparam CPU1_EXT_IRQ_ENABLE = 1'b0;
    assign irq1 = CPU1_EXT_IRQ_ENABLE ? irq0 : 1'b0;

endmodule
