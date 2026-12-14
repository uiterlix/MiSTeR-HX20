module hx20_dual_bus
(
    input wire clk,
    input wire cpu_ce,
    input wire cpu_bus_ce,
    input wire e_bus_ce,
    input wire t2_bus_ce,
    input wire reset,

    input wire [15:0] addr0,
    input wire [7:0]  dout0,
    output reg [7:0]  din0,
    input wire        rw0,
    input wire [15:0] cpu0_pc_dbg,
    input wire [15:0] cpu0_x_dbg,
    input wire [5:0]  cpu0_state_dbg,
    input wire [7:0]  cpu0_ccr_dbg,

    input wire [15:0] addr1,
    input wire [7:0]  dout1,
    output reg [7:0]  din1,
    input wire        rw1,
    input wire [15:0] cpu1_pc_dbg,
    input wire [5:0]  cpu1_state_dbg,

    output wire       irq_kb,
    output wire       sci_route,
    input  wire       tout0,
    input  wire       tout0_strobe,
    input  wire       tout1,
    input  wire       tout1_strobe,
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
    output wire [7:0]  dbg_ksc_out,































    output wire        dbg_piezo_out
);


    reg phase;
    wire [7:0] mem_out0;
    wire [7:0] mem_out1;

    always @(posedge clk or posedge reset)
        if (reset) phase <= 0;
        else phase <= ~phase;

    hx20_memory_shared mem (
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
        .reset(reset),
        .addr0(addr0),
        .data_in0(dout0),
        .data_out0(mem_out0),
        .rw0(rw0),
        .cpu0_pc_dbg(cpu0_pc_dbg),
        .cpu0_x_dbg(cpu0_x_dbg),
        .cpu0_state_dbg(cpu0_state_dbg),
        .cpu0_ccr_dbg(cpu0_ccr_dbg),
        .addr1(addr1),
        .data_in1(dout1),
        .data_out1(mem_out1),
        .rw1(rw1),
        .cpu1_pc_dbg(cpu1_pc_dbg),
        .cpu1_state_dbg(cpu1_state_dbg),
        .irq_key(irq_kb),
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
        .dbg_ksc_out(dbg_ksc_out),
        .dbg_piezo_out(dbg_piezo_out)
    );

    // Drive CPU data inputs combinationally from memory outputs
    always @(*) begin
        din0 = mem_out0;
        din1 = mem_out1;
    end

`ifdef HX20_TRACE_MEMSRC
    // Optional instrumentation for read source tracing.
    always @(posedge clk) begin
        string src0_s;
        string src1_s;

        // Determine source for CPU0
        if (rw0) begin
            if (addr0 < 16'h4000) src0_s = "RAM";
            else if (addr0 >= 16'h8000) begin
                case (addr0[15:13])
                    3'b100: src0_s = "ROM3";
                    3'b101: src0_s = "ROM2";
                    3'b110: src0_s = "ROM1";
                    3'b111: src0_s = "ROM0";
                    default: src0_s = "UNK";
                endcase
            end else src0_s = "UNMAP";
            $display("MEMSRC0 time=%0t addr=%04h data=%02h src=%s rw=%b", $time, addr0, mem_out0, src0_s, rw0);
        end

        // Determine source for CPU1
        if (rw1) begin
            if (addr1 < 16'h4000) src1_s = "RAM";
            else if (addr1 >= 16'h8000) begin
                case (addr1[15:13])
                    3'b100: src1_s = "ROM3";
                    3'b101: src1_s = "ROM2";
                    3'b110: src1_s = "ROM1";
                    3'b111: src1_s = "ROM0";
                    default: src1_s = "UNK";
                endcase
            end else src1_s = "UNMAP";
            $display("MEMSRC1 time=%0t addr=%04h data=%02h src=%s rw=%b", $time, addr1, mem_out1, src1_s, rw1);
        end
    end
`endif

endmodule
