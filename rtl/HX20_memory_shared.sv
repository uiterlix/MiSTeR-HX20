`timescale 1ns / 1ps

module hx20_memory_shared
(
    input  wire        clk,
    input  wire        cpu_ce,
    input  wire        cpu_bus_ce,
    input  wire        e_bus_ce,     // one real E cycle (614.4 kHz)
    input  wire        t2_bus_ce,    // 1.2288 MHz peripheral time base
    input  wire        reset,

    input  wire [15:0] addr0,
    input  wire [7:0]  data_in0,
    output reg  [7:0]  data_out0,
    input  wire        rw0,
    input  wire [15:0] cpu0_pc_dbg,
    input  wire [15:0] cpu0_x_dbg,
    input  wire [5:0]  cpu0_state_dbg,
    input  wire [7:0]  cpu0_ccr_dbg,

    input  wire [15:0] addr1,
    input  wire [7:0]  data_in1,
    output reg  [7:0]  data_out1,
    input  wire        rw1,
    input  wire [15:0] cpu1_pc_dbg,
    input  wire [5:0]  cpu1_state_dbg,
    output wire        irq_key,
    output wire        sci_route,     // master P22: SCI talks to the slave
    input  wire        tout0,        // master timer output compare pin
    input  wire        tout0_strobe,
    input  wire        tout1,        // slave timer output compare pin
    input  wire        tout1_strobe,
    input  wire [79:0] host_key_matrix,
    input  wire        host_keyboard_enable,
    input  wire [64:0] host_rtc,
    // Battery-backed RAM file (hx20_backup): one byte of the master's
    // $0040-$3FFF (RTC registers and RAM, internal RAM, main RAM).
    input  wire        exp_ram,       // 16 KB expansion RAM at $4000-$7FFF
    input  wire [14:0] bk_addr,
    input  wire        bk_we,
    input  wire [7:0]  bk_wdata,
    output reg  [7:0]  bk_rdata,      // valid three clocks after bk_addr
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
    output reg         tape_step,
    output wire        tape_motor,
    output wire        tape_out,      // slave P33 (cassette write data)
    output wire        tape_out_en,   // slave P33 configured as output
    // Internal microcassette (CAS0:) -- hx20_microcassette + second deck
    input  wire        cas0_active,   // CAS0 image mounted: real pins, no fakes
    input  wire        cas0_p20,      // tape read data (slave P20)
    input  wire        cas0_p40,      // tape running (slave P40)
    input  wire        cas0_p46,      // controller status (slave P46)
    input  wire        cas0_mi1,      // count signal (master P17)
    output reg  [15:0] slave_cycles,  // free-running slave E-cycle count
    output wire [7:0]  slave_p4,      // slave port 4 data register
    output wire        slave_p21,     // slave P21 (output compare level)
    input  wire [6:0]  lcd_pix_x,
    input  wire [5:0]  lcd_pix_y,
    output reg         lcd_pix_on,
    output wire [7:0]  dbg_ksc_out,

    output wire        dbg_piezo_out
);

`ifdef ALTERA_RESERVED_QIS
`ifndef SYNTHESIS
`define SYNTHESIS
`endif
`endif

// The slave CPU runs in single-chip mode, as on the real HX-20: it only sees
// its own registers ($0000-$001F), internal RAM ($0080-$00FF) and mask ROM
// ($F000-$FFFF).  It has no access to the master's RAM.

    // Synthesis path uses explicit altsyncram for shared RAM.
`ifndef SYNTHESIS
    (* ramstyle = "M10K, no_rw_check" *) reg [7:0] ram [0:32767];
`elsif HX20_SYNTHSIM
    reg [7:0] ram [0:32767];
`endif
    reg [7:0] low_io [0:77];
    // Slave MCU direct page uses low addresses beyond the internal I/O block
    // (notably the command-dispatch stub around 0x0070), so it needs a full
    // 0x00..0x7F backing store rather than just the register subset.
    reg [7:0] low_io1 [0:127];
    reg [7:0] low_sys_ram [0:49];
    reg [7:0] low_ram [0:127];
    reg [7:0] low_ram1 [0:127];
    reg [7:0] clock_regs [0:13];
    // Main-CPU low-page register model (manual 3.3.4 / 3.5.8):
    // 0x0020 KSC   : keyboard scan output (active-low column select)
    // 0x0022 KRTN  : keyboard return inputs 0..7
    // 0x0026 CTRL  (MAME hx20.cpp):
    // [2:0]=LCD CS (0 none, 1..n chip index), [3]=LCD C/_D,
    // [4]=KEY INT MASK, [5]=SERIAL POUT, [6]=MO1, [7]=MO2.
    // 0x0028 STAT  : [1:0]=KRTN9..8, [6]=_PWSW, [7]=_BUSY.
    // 0x002A LCDIF : LCD data byte write.
    reg [7:0] ksc_out;
    // Keyboard matrix model: key_matrix[col][row], 1 means pressed.
    reg [9:0] key_matrix [0:7];
    reg [7:0] krtn_lo_in;
    reg [1:0] krtn_hi_in;
    reg       pw_sw_in;
    reg       busy_so_in;
    reg [13:0] lcd_serial_cycles_left;
    reg [2:0]  lcd_serial_chip;
    reg [6:0]  lcd_serial_ptr;
    reg [3:0]  lcd_clock_tick;
    reg [7:0] control_26;
    reg [2:0] lcd_chip_sel;
    reg       lcd_cd;
    reg [7:0] lcd_fb [0:79];
    // CPU-side copy of the LCD controller RAM (readback and pixel set/clear),
    // in block RAM next to lcd_scan_mem (video side). One registered read
    // port: serial readback address, or the pending pixel read-modify-write.
    (* ramstyle = "M10K, no_rw_check" *) reg [7:0] lcd_cpu_mem [0:1023];
    reg [7:0] lcd_cpu_q;
    // Single write port shared by both LCD copies (data writes and pixel
    // set/clear never fall in the same clock): keeps them inferable as RAM.
    reg       lcd_w_en;
    reg [9:0] lcd_w_addr;
    reg [7:0] lcd_w_data;
    reg       lcd_rmw_go, lcd_rmw_wr, lcd_rmw_set;
    reg [9:0] lcd_rmw_addr;
    reg [2:0] lcd_rmw_bit;
    (* ramstyle = "M10K, no_rw_check" *) reg [7:0] lcd_scan_mem [0:1023];
    reg [6:0] lcd_ptr [0:5];
    reg [9:0] lcd_scan_addr_a;
    reg [7:0] lcd_scan_q_a;
    reg [2:0] lcd_scan_bit_q;
    reg [2:0] lcd_scan_bit_qq;
    reg       lcd_scan_valid_q;
    reg       lcd_scan_valid_qq;
    reg       lcd_shadow_valid;
    reg       lcd_cmd64_seen [0:5];
    reg       lcd_cmd63_seen [0:5];
    reg [5:0] lcd_direct_col [0:5];
    reg [3:0] lcd_direct_row_base [0:5];
    reg       lcd_direct_pending [0:5];
    // ICF1 clear for CPU1: armed when TCSR is read with ICF1 set,
    // completed when ICR ($0D or $0E) is subsequently read.
    // HD6301 FRC coherency latch (read 0x0009 then 0x000A):
    // keep a stable 16-bit snapshot while the core spends multiple cycles
    // on the low-byte read path.
    // Shadow registers: mirror CPU0-written BRAM-mapped locations for synthesis use
`ifdef SYNTHESIS
`endif
    reg       ioctl_download_d;
    reg [2:0] ioctl_session_slot;
    wire      ioctl_session_start = ioctl_download && ioctl_wr && (ioctl_addr == 27'd0);
    wire [2:0] ioctl_slot_idx = ioctl_rom_slot(ioctl_index);
    wire      ioctl_session_kick = (ioctl_download && !ioctl_download_d) ||
                                   ioctl_session_start ||
                                   (ioctl_download && ioctl_wr && (ioctl_session_slot != 3'd7) && (ioctl_slot_idx != ioctl_session_slot)) ||
                                   (ioctl_download && ioctl_wr && (ioctl_session_slot == 3'd7));
    wire [2:0] ioctl_slot_now = ioctl_session_kick ? ioctl_slot_idx : ioctl_session_slot;
    // Minimal slave peripheral input stubs (hex20-style).
    // Printer: P17 timing input, P16 reset/home input.
    reg       slv_prn_ts_in;
    reg       slv_prn_rs_in;
    reg [8:0] slv_prn_pulse_ctr;
    reg [7:0] slv_prn_head_pos;
    // Cassette load input to slave P32 (PORT3 bit2), idle low.
    reg       slv_cas_in;
    // RS232 load input to slave P20 (PORT2 bit0), idle high.
    reg       slv_rs232_in;
    // ------------------------------------------------------------------
    // External cassette (CAS1:) tape deck, hex20-style.
    // hx20_tape_player streams a mounted WAV; while the slave drives the
    // remote/motor line P30 low, one sample is consumed per
    // tape_rate/614400 slave E-cycles (E-cycles counted via the slave FRC
    // tick) and its level drives P32.  The real slave ROM (F793/F838/F894)
    // decodes the FSK signal and talks to the master over SCI exactly as on
    // hardware, so the synthetic SCI responder is disabled while a tape is
    // mounted.
    // ------------------------------------------------------------------
    reg [20:0] tape_acc = 21'd0;
    initial tape_step = 1'b0;
    assign tape_motor = low_io1[7'h04][0] && !low_io1[7'h06][0];
    assign tape_out_en = low_io1[7'h04][3];
    assign slave_p4    = low_io1[7'h07];
    assign slave_p21   = low_io1[7'h03][1];
    initial slave_cycles = 16'd0;
    assign tape_out    = low_io1[7'h04][3] & low_io1[7'h06][3];
    function automatic [7:0] rtc_bcd_to_bin(input [7:0] bcd_value);
        reg [7:0] tens_times_ten;
        begin
            tens_times_ten = ({4'd0, bcd_value[7:4]} << 3) + ({4'd0, bcd_value[7:4]} << 1);
            rtc_bcd_to_bin = tens_times_ten + {4'd0, bcd_value[3:0]};
        end
    endfunction

    function automatic [7:0] rtc_hex20_value(
        input [3:0] idx,
        input [7:0] reg_b,
        input [64:0] rtc,
        input [7:0] fallback
    );
        reg       binary_mode;
        reg       hour_mode_24;
        reg [7:0] sec_bcd;
        reg [7:0] min_bcd;
        reg [7:0] hour_bcd;
        reg [7:0] date_bcd;
        reg [7:0] month_bcd;
        reg [7:0] year_bcd;
        reg [7:0] hour_bin;
        reg [7:0] week_day;
        begin
            binary_mode = reg_b[2];
            hour_mode_24 = reg_b[1];
            sec_bcd = rtc[7:0];
            min_bcd = rtc[15:8];
            hour_bcd = rtc[23:16];
            date_bcd = rtc[31:24];
            month_bcd = rtc[39:32];
            year_bcd = rtc[47:40];
            hour_bin = rtc_bcd_to_bin(hour_bcd);
            week_day = rtc[55:48];
            case (idx)
                4'h0: rtc_hex20_value = binary_mode ? rtc_bcd_to_bin(sec_bcd) : sec_bcd;
                4'h1: rtc_hex20_value = 8'h00;
                4'h2: rtc_hex20_value = binary_mode ? rtc_bcd_to_bin(min_bcd) : min_bcd;
                4'h3: rtc_hex20_value = 8'h00;
                4'h4: begin
                    if (hour_mode_24) begin
                        rtc_hex20_value = binary_mode ? hour_bin : hour_bcd;
                    end else if (hour_bin > 8'd12) begin
                        rtc_hex20_value = (binary_mode ? hour_bin : hour_bcd) | 8'h80;
                    end else begin
                        rtc_hex20_value = binary_mode ? hour_bin : hour_bcd;
                    end
                end
                4'h5: rtc_hex20_value = 8'h00;
                4'h6: rtc_hex20_value = week_day;
                4'h7: rtc_hex20_value = binary_mode ? rtc_bcd_to_bin(date_bcd) : date_bcd;
                4'h8: rtc_hex20_value = binary_mode ? rtc_bcd_to_bin(month_bcd) : month_bcd;
                4'h9: rtc_hex20_value = binary_mode ? rtc_bcd_to_bin(year_bcd) : year_bcd;
                default: rtc_hex20_value = fallback;
            endcase
        end
    endfunction

    // HX-20 RAM at $0000-$3FFF. With the expansion unit's 16 KB RAM
    // (exp_ram, its full-RAM settings) $4000-$7FFF is RAM too, and the
    // internal option ROM there is off; without it the range reads $FF
    // (no option ROM is fitted).
    wire      ram_top_ok   = exp_ram ? !addr0[15] : (addr0 < 16'h4000);
    wire      cpu0_ram_sel = (addr0 >= 16'h0100) && ram_top_ok;
    // CPU bus cycles: one per E cycle (the cores hold addr/rw/data for the
    // whole cycle); e_bus_ce commits a write or a read side effect once.
    wire      ram_wr0 = e_bus_ce && (!rw0) && cpu0_ram_sel;
    // RAM port B: the battery-backed RAM file (hx20_backup).
    wire        bk_main = (bk_addr >= 15'h0100);
    wire [14:0] ram_addr_b = bk_addr;
    wire [7:0]  ram_data_a = data_in0;
    wire [7:0]  ram_data_b = bk_wdata;
    wire        ram_wren_b = bk_we && bk_main;

    function automatic [9:0] compute_krtn(input [7:0] ksc, input [9:0] c0, input [9:0] c1,
                                          input [9:0] c2, input [9:0] c3, input [9:0] c4,
                                          input [9:0] c5, input [9:0] c6, input [9:0] c7);
        reg [9:0] outv;
        reg [9:0] active_col;
        integer r;
        begin
            outv = 10'h3FF;
            // Match hex20 keyboard gate behavior:
            // KSC must be a single active-low line select (FE,FD,FB,F7,EF,DF,BF,7F).
            // 00/FF and any other values mean "no line selected".
            case (ksc)
                8'hFE: active_col = c0;
                8'hFD: active_col = c1;
                8'hFB: active_col = c2;
                8'hF7: active_col = c3;
                8'hEF: active_col = c4;
                8'hDF: active_col = c5;
                8'hBF: active_col = c6;
                8'h7F: active_col = c7;
                default: active_col = 10'h000;
            endcase
            for (r = 0; r < 10; r = r + 1) begin
                if (active_col[r]) begin
                    outv[r] = 1'b0;
                end
            end
            compute_krtn = outv;
        end
    endfunction






    wire [9:0] key_col0 = host_keyboard_enable ? ({host_key_matrix[9:0]}   | 10'h200) : key_matrix[0];
    wire [9:0] key_col1 = host_keyboard_enable ? ({host_key_matrix[19:10]} | 10'h200) : key_matrix[1];
    wire [9:0] key_col2 = host_keyboard_enable ? ({host_key_matrix[29:20]} | 10'h200) : key_matrix[2];
    wire [9:0] key_col3 = host_keyboard_enable ?  host_key_matrix[39:30]             : key_matrix[3];
    wire [9:0] key_col4 = host_keyboard_enable ?  host_key_matrix[49:40]             : key_matrix[4];
    wire [9:0] key_col5 = host_keyboard_enable ?  host_key_matrix[59:50]             : key_matrix[5];
    wire [9:0] key_col6 = host_keyboard_enable ?  host_key_matrix[69:60]             : key_matrix[6];
    wire [9:0] key_col7 = host_keyboard_enable ?  host_key_matrix[79:70]             : key_matrix[7];

    wire [9:0] krtn_matrix = compute_krtn(ksc_out,
                                          key_col0, key_col1, key_col2, key_col3,
                                          key_col4, key_col5, key_col6, key_col7);
    // Ignore the DIP switches (row 9 of columns 0-3) when detecting "new key pressed" edges.
    wire key_any_now = (|(key_col0 & 10'h1FF)) |
                       (|(key_col1 & 10'h1FF)) |
                       (|(key_col2 & 10'h1FF)) |
                       (|(key_col3 & 10'h1FF)) | (|key_col4) |
                       (|key_col5) | (|key_col6) | (|key_col7);
    // Keyboard interrupt (master IRQ1, also seen on P15): a level, low
    // while LCDCTL ($26) bit 4 is set and any key is down. The ROM keeps
    // bit 4 set while no key is down; its handler ($F580) clears it on
    // entry and scans from the OCF timer until every key is released, then
    // sets it again ($F5C3). The scan leaves KSC at $00, so every key
    // reaches the return lines, so KSC is not looked at here.
    wire kb_irq_unmask = control_26[4];
    assign irq_key = kb_irq_unmask & key_any_now;
    // Main CPU P22 is PORT3 bit2 and controls SCI routing to the slave path.
    // Use effective output state (DDR bit set and data latch high), not raw latch.
    wire p22_port3_data2 = low_io[7'h01][2];
    wire p22_ddr3_bit2 = low_io[7'h03][2];
    wire p22_route_en = p22_port3_data2 & p22_ddr3_bit2;
    assign sci_route = p22_route_en;
    assign dbg_ksc_out = ksc_out;
    assign dbg_piezo_out = low_io1[7'h00][5] & low_io1[7'h02][5];
`ifndef SYNTHESIS
    (* ramstyle = "M10K" *) reg [7:0] rom0 [0:8191];
    (* ramstyle = "M10K" *) reg [7:0] rom1 [0:8191];
    (* ramstyle = "M10K" *) reg [7:0] rom2 [0:8191];
    (* ramstyle = "M10K" *) reg [7:0] rom3 [0:8191];
    (* ramstyle = "M10K" *) reg [7:0] secrom [0:4095];
`endif

    localparam integer ROM_SIZE = 8192;

`ifndef SYNTHESIS
    task automatic load_rom_by_index(input integer rom_idx, input string filename);
        integer f;
        integer idx;
        integer ret;
        integer ch;
        integer max_size;
        reg [31:0] tmp;
        bit done;
        begin
            if (rom_idx == 4) begin
                max_size = 4096;
            end else begin
                max_size = ROM_SIZE;
            end
            idx = 0;
            f = $fopen(filename, "r");
            if (f == 0) begin
                $display("warning: could not open %s", filename);
            end else begin
                done = 0;
                while (!($feof(f)) && (idx < max_size) && !done) begin
                    ret = $fscanf(f, "%h", tmp);
                    if (ret == 1) begin
                        case (rom_idx)
                            0: rom0[idx] = tmp[7:0];
                            1: rom1[idx] = tmp[7:0];
                            2: rom2[idx] = tmp[7:0];
                            3: rom3[idx] = tmp[7:0];
                            4: secrom[idx] = tmp[7:0];
                        endcase
                        idx = idx + 1;
                    end else begin
                        ch = $fgetc(f);
                        if (ch <= 0) done = 1;
                    end
                end
                $fclose(f);
                if (idx < max_size) begin
                    $display("note: %s loaded %0d bytes (expected %0d)", filename, idx, max_size);
                end
            end
        end
    endtask
`endif

    // MiSTer ROM slot decode:
    // - boot auto-load may use index[5:0]=0 with slot encoded in either
    //   index[15:6] (legacy doc form) or index[15:8] (when ext bits live in [7:6]).
    // - manual OSD file slots use low indices (F1..F5 => 1..5), while [7:6]
    //   can carry extension index and must not invalidate the slot decode.
    // - compatibility: FA..FE style low indices 10..14.
    function automatic [2:0] ioctl_rom_slot(input [15:0] idx);
        reg [9:0] compact_idx;
        begin
            ioctl_rom_slot = 3'd7;
            compact_idx = idx[15:6];
            // Accept direct F-encoded menu slot IDs as used by some
            // MiSTer HPS builds (e.g. 0xF1..0xF5 or 0xFA..0xFE).
            case (idx[7:0])
                8'hF0, 8'hF1, 8'hF9, 8'hFA: ioctl_rom_slot = 3'd0;
                8'hF2, 8'hFB: ioctl_rom_slot = 3'd1;
                8'hF3, 8'hFC: ioctl_rom_slot = 3'd2;
                8'hF4, 8'hFD: ioctl_rom_slot = 3'd3;
                8'hF5, 8'hFE: ioctl_rom_slot = 3'd4;
                default: begin
                    // Some MiSTer autoload paths use plain zero-based IDs 0..4
                    // (without extension bits). Treat these as direct ROM slots.
                    if ((idx[15:8] == 8'h00) && (idx[7:6] == 2'b00) && (idx[5:0] <= 6'd4)) begin
                        ioctl_rom_slot = idx[2:0];
                    end else begin
                        // Common menu slot IDs (F1..F5 => low bits 1..5).
                        case (idx[5:0])
                            6'd1,  6'd10: ioctl_rom_slot = 3'd0;
                            6'd2,  6'd11: ioctl_rom_slot = 3'd1;
                            6'd3,  6'd12: ioctl_rom_slot = 3'd2;
                            6'd4,  6'd13: ioctl_rom_slot = 3'd3;
                            6'd5,  6'd14: ioctl_rom_slot = 3'd4;
                            default: begin
                                if (idx[5:0] == 6'd0) begin
                                    // Compact encoding used by auto-loader:
                                    // - zero-based boot IDs used by Main_MiSTer
                                    //   (boot0..boot4 => 0x0000..0x0100).
                                    if (compact_idx <= 10'd4) ioctl_rom_slot = compact_idx[2:0];
                                    else if (compact_idx >= 10'd10 && compact_idx <= 10'd14) ioctl_rom_slot = compact_idx[2:0] - 3'd2;
                                    else if ((idx[7:0] == 8'h00) && (idx[15:8] <= 8'd4)) ioctl_rom_slot = idx[10:8];
                                    else if ((idx[7:0] == 8'h00) && (idx[15:8] >= 8'd2) && (idx[15:8] <= 8'd5)) ioctl_rom_slot = idx[10:8] - 3'd1;
                                end
                            end
                        endcase
                    end
                end
            endcase
        end
    endfunction


`ifndef SYNTHESIS
    function automatic [7:0] map_read(input [15:0] a);
        begin
            // Main CPU low page: modeled separately from external RAM.
            if (a < 16'h0080) begin
                if (a == 16'h0020) begin
                    map_read = ksc_out;
                end else if (a == 16'h0002) begin
                    // Main CPU Port1 baseline with dynamic external input lines.
                    map_read = low_io[a[6:0]];
                    // P12 follows slave MCU P34 link (hex20 behavior).
                    map_read[2] = low_io1[7'h06][4];
                    // P17: microcassette count signal (MI1)
                    if (cas0_active) map_read[7] = cas0_mi1;
                end else if (a == 16'h0003) begin
                    map_read = low_io[a[6:0]];
                end else if (a == 16'h007D) begin
                    map_read = low_sys_ram[a[5:0] - 6'd14];
                end else if (a == 16'h0008) begin
                    map_read = low_io[a[6:0]];
                end else if (a == 16'h0009) begin
                    map_read = low_io[a[6:0]];
                end else if (a == 16'h000A) begin
                    map_read = low_io[a[6:0]];
                end else if (a == 16'h0011) begin
                    // TRCSR (SCI status/control).
                    // Bit5 defaults high after reset, bit7 is RX full.
                    map_read = low_io[a[6:0]];
                end else if (a == 16'h0022) begin
                    // Keyboard return lines 0..7.
                    map_read = krtn_lo_in;
                end else if (a == 16'h0026) begin
                    map_read = control_26;
                end else if (a == 16'h0028) begin
                    // KRTN8..9 + power switch + BUSY in MAME-compatible bit lanes.
                    map_read = {busy_so_in, pw_sw_in, 4'b1111, krtn_hi_in};
                end else if (a == 16'h002A || a == 16'h002B) begin
                    // Keep LCD data/control reads as idle-high bus behavior.
                    map_read = 8'hFF;
                end else if (a >= 16'h0040 && a <= 16'h0049) begin
                    map_read = rtc_hex20_value(a[3:0], clock_regs[4'hB], host_rtc, clock_regs[a[3:0]]);
                end else if (a >= 16'h004A && a <= 16'h004D) begin
                    map_read = clock_regs[a[3:0]];
                end else if (a >= 16'h004E) begin
                    map_read = low_sys_ram[a[5:0] - 6'd14];
                end else begin
                    map_read = low_io[a[6:0]];
                end
            end else if (a < 16'h0100) begin
                map_read = low_ram[a[6:0]];
            end else if (a < 16'h4000 || (exp_ram && a < 16'h8000)) begin
                map_read = ram[a[14:0]];
            end else if (a < 16'h8000) begin
                map_read = 8'hFF;
            end else if (a >= 16'h8000) begin
                case (a[15:13])
                    3'b100: map_read = rom3[a[12:0]];
                    3'b101: map_read = rom2[a[12:0]];
                    3'b110: map_read = rom1[a[12:0]];
                    3'b111: map_read = rom0[a[12:0]];
                    default: map_read = 8'hFF;
                endcase
            end else begin
                map_read = 8'hFF;
            end
        end
    endfunction

    function automatic [7:0] map_read_cpu1(input [15:0] a);
        begin
            // Secondary CPU has its own internal low-page state.
            if (a < 16'h0080) begin
                if (a == 16'h0011) begin
                    map_read_cpu1 = low_io1[a[6:0]];
                end else if (a == 16'h0002) begin
                    // Slave PORT1 read overlays external printer input lines.
                    map_read_cpu1 = low_io1[a[6:0]];
                    map_read_cpu1[7] = slv_prn_ts_in; // P17 timing signal
                    map_read_cpu1[6] = slv_prn_rs_in; // P16 reset/home
                end else if (a == 16'h0003) begin
                    // Slave PORT2 read overlays external RS232 RX line.
                    map_read_cpu1 = low_io1[a[6:0]];
                    if (!low_io1[7'h01][0]) begin
                        map_read_cpu1[0] = cas0_active ? cas0_p20 : slv_rs232_in; // P20 input only
                    end
                end else if (a == 16'h0006) begin
                    // Slave PORT3 read overlays external cassette input.
                    map_read_cpu1 = low_io1[a[6:0]];
                    map_read_cpu1[2] = slv_cas_in; // P32
                end else if (a == 16'h0007 && cas0_active) begin
                    // Slave PORT4: microcassette controller status lines.
                    map_read_cpu1 = low_io1[a[6:0]];
                    map_read_cpu1[0] = cas0_p40;  // tape running
                    map_read_cpu1[6] = cas0_p46;  // HSW / CNT
                    map_read_cpu1[7] = 1'b1;      // P47 carrier detect: none
                end else if (a == 16'h0008) begin
                    map_read_cpu1 = low_io1[a[6:0]];
                end else if (a == 16'h0009) begin
                    map_read_cpu1 = low_io1[a[6:0]];
                end else if (a == 16'h000A) begin
                    map_read_cpu1 = low_io1[a[6:0]];
                end else if (a == 16'h002A || a == 16'h002B) begin
                    map_read_cpu1 = 8'hFF;
                end else begin
                    map_read_cpu1 = low_io1[a[6:0]];
                end
            end else if (a < 16'h0100) begin
                map_read_cpu1 = low_ram1[a[6:0]];
            end else if (a >= 16'hF000) begin
                begin
                    reg [11:0] secrom_idx;
                    reg [7:0]  secrom_byte;
                    secrom_idx = a[11:0];
                    secrom_byte = secrom[secrom_idx];
                    map_read_cpu1 = secrom_byte;
                end
            end else begin
                map_read_cpu1 = 8'hFF;
            end
        end
    endfunction
`endif

`ifdef SYNTHESIS
    wire [7:0] ram_q_a;
    wire [7:0] ram_q_b;
    wire [7:0] rom0_q_a;
    wire [7:0] rom1_q_a;
    wire [7:0] rom2_q_a;
    wire [7:0] rom3_q_a;
    wire [7:0] rom0_q_b;
    wire [7:0] rom1_q_b;
    wire [7:0] rom2_q_b;
    wire [7:0] rom3_q_b;
    wire [7:0] secrom_q_a;

    wire [2:0] ioctl_slot_active = ioctl_slot_now;
    wire rom0_io_wr = ioctl_download && ioctl_wr && (ioctl_slot_active == 3'd0) && (ioctl_addr < 27'd8192);
    wire rom1_io_wr = ioctl_download && ioctl_wr && (ioctl_slot_active == 3'd1) && (ioctl_addr < 27'd8192);
    wire rom2_io_wr = ioctl_download && ioctl_wr && (ioctl_slot_active == 3'd2) && (ioctl_addr < 27'd8192);
    wire rom3_io_wr = ioctl_download && ioctl_wr && (ioctl_slot_active == 3'd3) && (ioctl_addr < 27'd8192);
    wire secrom_io_wr = ioctl_download && ioctl_wr && (ioctl_slot_active == 3'd4) && (ioctl_addr < 27'd4096);

    wire [12:0] rom0_addr_b = rom0_io_wr ? ioctl_addr[12:0] : addr1[12:0];
    wire [12:0] rom1_addr_b = rom1_io_wr ? ioctl_addr[12:0] : addr1[12:0];
    wire [12:0] rom2_addr_b = rom2_io_wr ? ioctl_addr[12:0] : addr1[12:0];
    wire [12:0] rom3_addr_b = rom3_io_wr ? ioctl_addr[12:0] : addr1[12:0];
    wire [11:0] secrom_addr_b = secrom_io_wr ? ioctl_addr[11:0] : addr1[11:0];
    altsyncram ram_mem
    (
        .clock0(clk),
        .address_a(addr0[14:0]),
        .data_a(ram_data_a),
        .wren_a(ram_wr0),
        .q_a(ram_q_a),
        .clock1(clk),
        .address_b(ram_addr_b),
        .data_b(ram_data_b),
        .wren_b(ram_wren_b),
        .q_b(ram_q_b),
        .aclr0(1'b0),
        .aclr1(1'b0),
        .addressstall_a(1'b0),
        .addressstall_b(1'b0),
        .byteena_a(1'b1),
        .byteena_b(1'b1),
        .clocken0(1'b1),
        .clocken1(1'b1),
        .clocken2(1'b1),
        .clocken3(1'b1),
        .eccstatus(),
        .rden_a(1'b1),
        .rden_b(1'b1)
    );
    defparam
        ram_mem.numwords_a = 32768,
        ram_mem.widthad_a = 15,
        ram_mem.width_a = 8,
        ram_mem.numwords_b = 32768,
        ram_mem.widthad_b = 15,
        ram_mem.width_b = 8,
        ram_mem.intended_device_family = "Cyclone V",
        ram_mem.lpm_type = "altsyncram",
        ram_mem.operation_mode = "BIDIR_DUAL_PORT",
        ram_mem.outdata_aclr_a = "NONE",
        ram_mem.outdata_aclr_b = "NONE",
        ram_mem.outdata_reg_a = "CLOCK0",
        ram_mem.outdata_reg_b = "CLOCK1",
        ram_mem.power_up_uninitialized = "FALSE",
        ram_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        ram_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        ram_mem.width_byteena_a = 1,
        ram_mem.width_byteena_b = 1,
        ram_mem.clock_enable_input_a = "BYPASS",
        ram_mem.clock_enable_input_b = "BYPASS",
        ram_mem.clock_enable_output_a = "BYPASS",
        ram_mem.clock_enable_output_b = "BYPASS";
    altsyncram rom0_mem
    (
        .clock0(clk),
        .address_a(addr0[12:0]),
        .data_a(8'h00),
        .wren_a(1'b0),
        .q_a(rom0_q_a),
        .clock1(clk),
        .address_b(rom0_addr_b),
        .data_b(ioctl_dout),
        .wren_b(rom0_io_wr),
        .q_b(rom0_q_b),
        .aclr0(1'b0),
        .aclr1(1'b0),
        .addressstall_a(1'b0),
        .addressstall_b(1'b0),
        .byteena_a(1'b1),
        .byteena_b(1'b1),
        .clocken0(1'b1),
        .clocken1(1'b1),
        .clocken2(1'b1),
        .clocken3(1'b1),
        .eccstatus(),
        .rden_a(1'b1),
        .rden_b(1'b1)
    );
    defparam
        rom0_mem.numwords_a = 8192,
        rom0_mem.widthad_a = 13,
        rom0_mem.width_a = 8,
        rom0_mem.numwords_b = 8192,
        rom0_mem.widthad_b = 13,
        rom0_mem.width_b = 8,
        rom0_mem.intended_device_family = "Cyclone V",
        rom0_mem.lpm_type = "altsyncram",
        rom0_mem.operation_mode = "BIDIR_DUAL_PORT",
        rom0_mem.outdata_aclr_a = "NONE",
        rom0_mem.outdata_aclr_b = "NONE",
        rom0_mem.outdata_reg_a = "CLOCK0",
        rom0_mem.outdata_reg_b = "UNREGISTERED",
        rom0_mem.power_up_uninitialized = "FALSE",
        rom0_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        rom0_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        rom0_mem.width_byteena_a = 1,
        rom0_mem.width_byteena_b = 1,
        rom0_mem.clock_enable_input_a = "BYPASS",
        rom0_mem.clock_enable_input_b = "BYPASS",
        rom0_mem.clock_enable_output_a = "BYPASS",
`ifndef SYNTHESIS
        rom0_mem.clock_enable_output_b = "BYPASS",
        rom0_mem.init_file = "rom/rom0.mif";
`else
        rom0_mem.clock_enable_output_b = "BYPASS";
`endif

    altsyncram rom1_mem
    (
        .clock0(clk),
        .address_a(addr0[12:0]),
        .data_a(8'h00),
        .wren_a(1'b0),
        .q_a(rom1_q_a),
        .clock1(clk),
        .address_b(rom1_addr_b),
        .data_b(ioctl_dout),
        .wren_b(rom1_io_wr),
        .q_b(rom1_q_b),
        .aclr0(1'b0),
        .aclr1(1'b0),
        .addressstall_a(1'b0),
        .addressstall_b(1'b0),
        .byteena_a(1'b1),
        .byteena_b(1'b1),
        .clocken0(1'b1),
        .clocken1(1'b1),
        .clocken2(1'b1),
        .clocken3(1'b1),
        .eccstatus(),
        .rden_a(1'b1),
        .rden_b(1'b1)
    );
    defparam
        rom1_mem.numwords_a = 8192,
        rom1_mem.widthad_a = 13,
        rom1_mem.width_a = 8,
        rom1_mem.numwords_b = 8192,
        rom1_mem.widthad_b = 13,
        rom1_mem.width_b = 8,
        rom1_mem.intended_device_family = "Cyclone V",
        rom1_mem.lpm_type = "altsyncram",
        rom1_mem.operation_mode = "BIDIR_DUAL_PORT",
        rom1_mem.outdata_aclr_a = "NONE",
        rom1_mem.outdata_aclr_b = "NONE",
        rom1_mem.outdata_reg_a = "CLOCK0",
        rom1_mem.outdata_reg_b = "UNREGISTERED",
        rom1_mem.power_up_uninitialized = "FALSE",
        rom1_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        rom1_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        rom1_mem.width_byteena_a = 1,
        rom1_mem.width_byteena_b = 1,
        rom1_mem.clock_enable_input_a = "BYPASS",
        rom1_mem.clock_enable_input_b = "BYPASS",
        rom1_mem.clock_enable_output_a = "BYPASS",
`ifndef SYNTHESIS
        rom1_mem.clock_enable_output_b = "BYPASS",
        rom1_mem.init_file = "rom/rom1.mif";
`else
        rom1_mem.clock_enable_output_b = "BYPASS";
`endif

    altsyncram rom2_mem
    (
        .clock0(clk),
        .address_a(addr0[12:0]),
        .data_a(8'h00),
        .wren_a(1'b0),
        .q_a(rom2_q_a),
        .clock1(clk),
        .address_b(rom2_addr_b),
        .data_b(ioctl_dout),
        .wren_b(rom2_io_wr),
        .q_b(rom2_q_b),
        .aclr0(1'b0),
        .aclr1(1'b0),
        .addressstall_a(1'b0),
        .addressstall_b(1'b0),
        .byteena_a(1'b1),
        .byteena_b(1'b1),
        .clocken0(1'b1),
        .clocken1(1'b1),
        .clocken2(1'b1),
        .clocken3(1'b1),
        .eccstatus(),
        .rden_a(1'b1),
        .rden_b(1'b1)
    );
    defparam
        rom2_mem.numwords_a = 8192,
        rom2_mem.widthad_a = 13,
        rom2_mem.width_a = 8,
        rom2_mem.numwords_b = 8192,
        rom2_mem.widthad_b = 13,
        rom2_mem.width_b = 8,
        rom2_mem.intended_device_family = "Cyclone V",
        rom2_mem.lpm_type = "altsyncram",
        rom2_mem.operation_mode = "BIDIR_DUAL_PORT",
        rom2_mem.outdata_aclr_a = "NONE",
        rom2_mem.outdata_aclr_b = "NONE",
        rom2_mem.outdata_reg_a = "CLOCK0",
        rom2_mem.outdata_reg_b = "UNREGISTERED",
        rom2_mem.power_up_uninitialized = "FALSE",
        rom2_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        rom2_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        rom2_mem.width_byteena_a = 1,
        rom2_mem.width_byteena_b = 1,
        rom2_mem.clock_enable_input_a = "BYPASS",
        rom2_mem.clock_enable_input_b = "BYPASS",
        rom2_mem.clock_enable_output_a = "BYPASS",
`ifndef SYNTHESIS
        rom2_mem.clock_enable_output_b = "BYPASS",
        rom2_mem.init_file = "rom/rom2.mif";
`else
        rom2_mem.clock_enable_output_b = "BYPASS";
`endif

    altsyncram rom3_mem
    (
        .clock0(clk),
        .address_a(addr0[12:0]),
        .data_a(8'h00),
        .wren_a(1'b0),
        .q_a(rom3_q_a),
        .clock1(clk),
        .address_b(rom3_addr_b),
        .data_b(ioctl_dout),
        .wren_b(rom3_io_wr),
        .q_b(rom3_q_b),
        .aclr0(1'b0),
        .aclr1(1'b0),
        .addressstall_a(1'b0),
        .addressstall_b(1'b0),
        .byteena_a(1'b1),
        .byteena_b(1'b1),
        .clocken0(1'b1),
        .clocken1(1'b1),
        .clocken2(1'b1),
        .clocken3(1'b1),
        .eccstatus(),
        .rden_a(1'b1),
        .rden_b(1'b1)
    );
    defparam
        rom3_mem.numwords_a = 8192,
        rom3_mem.widthad_a = 13,
        rom3_mem.width_a = 8,
        rom3_mem.numwords_b = 8192,
        rom3_mem.widthad_b = 13,
        rom3_mem.width_b = 8,
        rom3_mem.intended_device_family = "Cyclone V",
        rom3_mem.lpm_type = "altsyncram",
        rom3_mem.operation_mode = "BIDIR_DUAL_PORT",
        rom3_mem.outdata_aclr_a = "NONE",
        rom3_mem.outdata_aclr_b = "NONE",
        rom3_mem.outdata_reg_a = "CLOCK0",
        rom3_mem.outdata_reg_b = "UNREGISTERED",
        rom3_mem.power_up_uninitialized = "FALSE",
        rom3_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        rom3_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        rom3_mem.width_byteena_a = 1,
        rom3_mem.width_byteena_b = 1,
        rom3_mem.clock_enable_input_a = "BYPASS",
        rom3_mem.clock_enable_input_b = "BYPASS",
        rom3_mem.clock_enable_output_a = "BYPASS",
`ifndef SYNTHESIS
        rom3_mem.clock_enable_output_b = "BYPASS",
        rom3_mem.init_file = "rom/rom3.mif";
`else
        rom3_mem.clock_enable_output_b = "BYPASS";
`endif

    altsyncram secrom_mem
    (
        .clock0(clk),
        .address_a(addr1[11:0]),
        .data_a(8'h00),
        .wren_a(1'b0),
        .q_a(secrom_q_a),
        .clock1(clk),
        .address_b(secrom_addr_b),
        .data_b(ioctl_dout),
        .wren_b(secrom_io_wr),
        .q_b(),
        .aclr0(1'b0),
        .aclr1(1'b0),
        .addressstall_a(1'b0),
        .addressstall_b(1'b0),
        .byteena_a(1'b1),
        .byteena_b(1'b1),
        .clocken0(1'b1),
        .clocken1(1'b1),
        .clocken2(1'b1),
        .clocken3(1'b1),
        .eccstatus(),
        .rden_a(1'b1),
        .rden_b(1'b1)
    );
    defparam
        secrom_mem.numwords_a = 4096,
        secrom_mem.widthad_a = 12,
        secrom_mem.width_a = 8,
        secrom_mem.numwords_b = 4096,
        secrom_mem.widthad_b = 12,
        secrom_mem.width_b = 8,
        secrom_mem.intended_device_family = "Cyclone V",
        secrom_mem.lpm_type = "altsyncram",
        secrom_mem.operation_mode = "BIDIR_DUAL_PORT",
        secrom_mem.outdata_aclr_a = "NONE",
        secrom_mem.outdata_aclr_b = "NONE",
        secrom_mem.outdata_reg_a = "CLOCK0",
        secrom_mem.outdata_reg_b = "UNREGISTERED",
        secrom_mem.power_up_uninitialized = "FALSE",
        secrom_mem.read_during_write_mode_port_a = "NEW_DATA_NO_NBE_READ",
        secrom_mem.read_during_write_mode_port_b = "NEW_DATA_NO_NBE_READ",
        secrom_mem.width_byteena_a = 1,
        secrom_mem.width_byteena_b = 1,
        secrom_mem.clock_enable_input_a = "BYPASS",
        secrom_mem.clock_enable_input_b = "BYPASS",
        secrom_mem.clock_enable_output_a = "BYPASS",
`ifndef SYNTHESIS
        secrom_mem.clock_enable_output_b = "BYPASS",
        secrom_mem.init_file = "rom/secondary.mif";
`else
        secrom_mem.clock_enable_output_b = "BYPASS";
`endif

    function automatic [7:0] map_read_synth_cpu0_lo(input [15:0] a);
        begin
            if (a < 16'h0080) begin
                if (a == 16'h0020) begin
                    map_read_synth_cpu0_lo = ksc_out;
                end else if (a == 16'h0002) begin
                    map_read_synth_cpu0_lo = low_io[a];
                    map_read_synth_cpu0_lo[2] = low_io1[16'h0006][4];
                    if (cas0_active) map_read_synth_cpu0_lo[7] = cas0_mi1;  // P17: MI1
                end else if (a == 16'h0003) begin
                    map_read_synth_cpu0_lo = low_io[a];
                end else if (a == 16'h007D) begin
                    map_read_synth_cpu0_lo = low_sys_ram[a - 16'h004E];
                end else if (a == 16'h0008) begin
                    map_read_synth_cpu0_lo = low_io[a];
                end else if (a == 16'h0009) begin
                    map_read_synth_cpu0_lo = low_io[a];
                end else if (a == 16'h000A) begin
                    map_read_synth_cpu0_lo = low_io[a];
                end else if (a == 16'h0011) begin
                    map_read_synth_cpu0_lo = low_io[a];
                end else if (a == 16'h0022) begin
                    map_read_synth_cpu0_lo = krtn_lo_in;
                end else if (a == 16'h0026) begin
                    map_read_synth_cpu0_lo = control_26;
                end else if (a == 16'h0028) begin
                    map_read_synth_cpu0_lo = {busy_so_in, pw_sw_in, 4'b1111, krtn_hi_in};
                end else if (a == 16'h002A || a == 16'h002B) begin
                    map_read_synth_cpu0_lo = 8'hFF;
                end else if (a >= 16'h0040 && a <= 16'h0049) begin
                    map_read_synth_cpu0_lo = rtc_hex20_value(a[3:0], clock_regs[4'hB], host_rtc, clock_regs[a[3:0]]);
                end else if (a >= 16'h004A && a <= 16'h004D) begin
                    map_read_synth_cpu0_lo = clock_regs[a[3:0]];
                end else if (a >= 16'h004E) begin
                    map_read_synth_cpu0_lo = low_sys_ram[a - 16'h004E];
                end else begin
                    map_read_synth_cpu0_lo = low_io[a];
                end
            end else if (a < 16'h0100) begin
                map_read_synth_cpu0_lo = low_ram[a[6:0]];
            end else begin
                map_read_synth_cpu0_lo = 8'hFF;
            end
        end
    endfunction

    function automatic [7:0] map_read_synth_cpu1_lo(input [15:0] a);
        begin
            if (a < 16'h0080) begin
                if (a == 16'h0011) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                end else if (a == 16'h0002) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                    map_read_synth_cpu1_lo[7] = slv_prn_ts_in;
                    map_read_synth_cpu1_lo[6] = slv_prn_rs_in;
                end else if (a == 16'h0003) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                    if (!low_io1[16'h0001][0]) begin
                        map_read_synth_cpu1_lo[0] = cas0_active ? cas0_p20 : slv_rs232_in;
                    end
                end else if (a == 16'h0006) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                    map_read_synth_cpu1_lo[2] = slv_cas_in;
                end else if (a == 16'h0007 && cas0_active) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                    map_read_synth_cpu1_lo[0] = cas0_p40;   // tape running
                    map_read_synth_cpu1_lo[6] = cas0_p46;   // HSW / CNT
                    map_read_synth_cpu1_lo[7] = 1'b1;       // P47: no carrier
                end else if (a == 16'h0008) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                end else if (a == 16'h0009) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                end else if (a == 16'h000A) begin
                    map_read_synth_cpu1_lo = low_io1[a];
                end else if (a == 16'h002A || a == 16'h002B) begin
                    map_read_synth_cpu1_lo = 8'hFF;
                end else begin
                    map_read_synth_cpu1_lo = low_io1[a];
                end
            end else if (a < 16'h0100) begin
                map_read_synth_cpu1_lo = low_ram1[a[6:0]];
            end else begin
                map_read_synth_cpu1_lo = 8'hFF;
            end
        end
    endfunction

    reg [7:0] data_out0_next;
    reg [7:0] data_out1_next;

    always @(*) begin
        if (addr0 < 16'h0100) begin
            data_out0_next = map_read_synth_cpu0_lo(addr0);
        end else if (addr0 < 16'h8000) begin
            // Make mixed-port shared-RAM reads deterministic instead of relying on
            // vendor default read-during-write behavior across ports.
            if (!cpu0_ram_sel) data_out0_next = 8'hFF;
            else if (ram_wr0) data_out0_next = ram_data_a;
            else if (ram_wren_b && (ram_addr_b == addr0[14:0])) data_out0_next = ram_data_b;
            else data_out0_next = ram_q_a;
        end else if (addr0 >= 16'h8000) begin
            case (addr0[15:13])
                3'b100: data_out0_next = rom3_q_a;
                3'b101: data_out0_next = rom2_q_a;
                3'b110: data_out0_next = rom1_q_a;
                3'b111: data_out0_next = rom0_q_a;
                default: data_out0_next = 8'hFF;
            endcase
        end else begin
            data_out0_next = 8'hFF;
        end

        if (addr1 < 16'h0100) begin
            data_out1_next = map_read_synth_cpu1_lo(addr1);
        end else if (addr1 >= 16'hF000) begin
            data_out1_next = secrom_q_a;
        end else begin
            data_out1_next = 8'hFF;
        end
    end
`else
    reg [7:0] data_out0_next;
    reg [7:0] data_out1_next;

    always @(*) begin
        data_out0_next = map_read(addr0);
        if (cpu0_ram_sel) begin
            if (ram_wr0) data_out0_next = ram_data_a;
            else if (ram_wren_b && (ram_addr_b == addr0[14:0])) data_out0_next = ram_data_b;
        end

        data_out1_next = map_read_cpu1(addr1);
    end

`endif

    always @(*) begin
        data_out0 = data_out0_next;
        data_out1 = data_out1_next;
    end

    always @(posedge clk or posedge reset) begin : lcd_scan_ram_proc
        if (reset) begin
            lcd_scan_q_a <= 8'h00;
        end else begin
            lcd_scan_q_a <= lcd_scan_mem[lcd_scan_addr_a];
        end
    end

    always @(posedge clk) begin : lcd_ram_write_proc
        if (lcd_w_en) begin
            lcd_scan_mem[lcd_w_addr] <= lcd_w_data;
            lcd_cpu_mem[lcd_w_addr]  <= lcd_w_data;
        end
    end

    always @(posedge clk) begin : lcd_cpu_ram_proc
        lcd_cpu_q <= lcd_cpu_mem[(lcd_rmw_go || lcd_rmw_wr) ? lcd_rmw_addr : {lcd_serial_chip, lcd_serial_ptr}];
    end

    always @(posedge clk or posedge reset) begin : lcd_scanout_proc
        reg [2:0] chip_next;
        reg [6:0] ptr_next;
        if (reset) begin
            lcd_pix_on <= 1'b0;
            lcd_scan_addr_a <= 10'd0;
            lcd_scan_bit_q <= 3'd0;
            lcd_scan_bit_qq <= 3'd0;
            lcd_scan_valid_q <= 1'b0;
            lcd_scan_valid_qq <= 1'b0;
        end else begin
            // Stage 1 registers the LCD byte address, stage 2 uses the shadow
            // RAM byte that came back on the following cycle. This removes the
            // wide lcd_ram register mux from the live video path.
            lcd_pix_on <= (lcd_shadow_valid && lcd_scan_valid_qq) ? lcd_scan_q_a[lcd_scan_bit_qq] : 1'b0;

            chip_next = 3'd0;
            ptr_next = 7'd0;
            lcd_scan_bit_q <= lcd_pix_y[2:0];
            lcd_scan_bit_qq <= lcd_scan_bit_q;
            lcd_scan_valid_q <= (lcd_pix_x < 7'd120) && (lcd_pix_y < 6'd32);
            lcd_scan_valid_qq <= lcd_scan_valid_q;

            if (lcd_pix_x < 7'd40) begin
                chip_next = 3'd0;
                ptr_next = lcd_pix_x;
            end else if (lcd_pix_x < 7'd80) begin
                chip_next = 3'd1;
                ptr_next = lcd_pix_x - 7'd40;
            end else begin
                chip_next = 3'd2;
                ptr_next = lcd_pix_x - 7'd80;
            end

            if (lcd_pix_y[4]) chip_next = chip_next + 3'd3;
            if (lcd_pix_y[3]) ptr_next = ptr_next + 7'd64;

            lcd_scan_addr_a <= {chip_next, ptr_next};
        end
    end


    initial begin
        integer i;
        integer c;
`ifndef SYNTHESIS
        for (i = 0; i < 32768; i = i + 1) begin
            ram[i] = 8'h00;
        end
`elsif HX20_SYNTHSIM
        for (i = 0; i < 32768; i = i + 1) begin
            ram[i] = 8'h00;
        end
`endif
`ifndef SYNTHESIS
        for (i = 0; i < 78; i = i + 1) begin
            low_io[i] = 8'h00;
        end
        for (i = 0; i < 128; i = i + 1) begin
            low_io1[i] = 8'h00;
        end
        for (i = 0; i < 50; i = i + 1) begin
            low_sys_ram[i] = 8'h00;
        end
        for (i = 0; i < 14; i = i + 1) begin
            clock_regs[i] = 8'h00;
        end
        for (i = 0; i < 128; i = i + 1) begin
            low_ram[i] = 8'h00;
            low_ram1[i] = 8'h00;
        end
        ksc_out = 8'h00;
        for (i = 0; i < 8; i = i + 1) begin
            key_matrix[i] = 10'h000;
        end
        // Match hex20 default keyboard DIP charset selection (US):
        // DIP1..DIP3 map to scancodes 0x48..0x4A => line 0..2, gate-B bit1.
        key_matrix[0][9] = 1'b1; // DIP1
        key_matrix[1][9] = 1'b1; // DIP2
        key_matrix[2][9] = 1'b1; // DIP3
        // Input lines default high (no key pressed).
        krtn_lo_in = 8'hFF;
        krtn_hi_in = 2'b11;
        pw_sw_in = 1'b1;
        busy_so_in = 1'b1;
        lcd_serial_cycles_left = 14'd0;
        lcd_serial_chip = 3'd0;
        lcd_serial_ptr = 7'd0;
        lcd_rmw_go = 1'b0;
        lcd_rmw_wr = 1'b0;
        lcd_w_en = 1'b0;
        lcd_w_addr = 10'd0;
        lcd_w_data = 8'h00;
        lcd_rmw_set = 1'b0;
        lcd_rmw_addr = 10'd0;
        lcd_rmw_bit = 3'd0;
        for (i = 0; i < 1024; i = i + 1) lcd_cpu_mem[i] = 8'h00;
        lcd_clock_tick = 4'd0;
        // 0x0026 model:
        // [2:0]=CS, [3]=C/_D, [4]=key IRQ unmask, [5]=serial pout.
        control_26 = 8'h10;
        lcd_chip_sel = 3'd0;
        lcd_cd = 1'b0;
        slv_prn_ts_in = 1'b1;
        slv_prn_rs_in = 1'b1;
        slv_prn_pulse_ctr = 9'd0;
        slv_prn_head_pos = 8'd0;
        slv_cas_in = 1'b0;
        slv_rs232_in = 1'b1;
        for (i = 0; i < 80; i = i + 1) begin
            lcd_fb[i] = 8'h20;
        end
        for (i = 0; i < 4096; i = i + 1) begin
            secrom[i] = 8'hFF;
        end
        for (c = 0; c < 6; c = c + 1) begin
            lcd_ptr[c] = 7'd0;
            lcd_cmd64_seen[c] = 1'b0;
            lcd_cmd63_seen[c] = 1'b0;
            lcd_direct_col[c] = 6'd0;
            lcd_direct_row_base[c] = 4'd0;
            lcd_direct_pending[c] = 1'b0;
        end

        load_rom_by_index(0, "rom/rom0.hex");
        load_rom_by_index(1, "rom/rom1.hex");
        load_rom_by_index(2, "rom/rom2.hex");
        load_rom_by_index(3, "rom/rom3.hex");
        load_rom_by_index(4, "rom/secondary.hex");

        // Keep low-page state at reset defaults; BIOS probes these locations
        // as I/O/status and should not see ROM image data.
        low_io[7'h14] = 8'h40;
        low_io[7'h02] = 8'hF8;
        low_io[7'h08] = 8'h00;
        low_io[7'h0B] = 8'hFF;
        low_io[7'h0C] = 8'hFF;
        low_io1[7'h14] = 8'h40;
        low_io1[7'h02] = 8'h00;
        low_io1[7'h08] = 8'h00;
        low_io1[7'h0B] = 8'hFF;
        low_io1[7'h0C] = 8'hFF;
`else
        // In synthesis the shared RAM keeps its bootstrap init, but ROM contents
        // are supplied later by the VHD runtime loader rather than baked in.
`endif

    end

    always @(posedge clk) begin
        ioctl_download_d <= ioctl_download;
        if (reset) begin
            ioctl_session_slot <= 3'd7;
        end else begin
            if (ioctl_session_kick) begin
                ioctl_session_slot <= ioctl_slot_idx;
            end else if (!ioctl_download && ioctl_download_d) begin
                ioctl_session_slot <= 3'd7;
            end
        end
    end

    always @(posedge clk) begin


        if (reset) begin
            integer c;
            integer k;
            integer fb_i;
            ksc_out <= 8'h00;
            control_26 <= 8'h10;
            krtn_lo_in <= 8'hFF;
            krtn_hi_in <= 2'b11;
            pw_sw_in <= 1'b1;
            busy_so_in <= 1'b1;
`ifdef SYNTHESIS
`endif
            lcd_serial_cycles_left <= 14'd0;
            lcd_serial_chip <= 3'd0;
            lcd_serial_ptr <= 7'd0;
            lcd_rmw_go <= 1'b0;
            lcd_rmw_wr <= 1'b0;
            lcd_w_en <= 1'b0;
            lcd_clock_tick <= 4'd0;
            lcd_shadow_valid <= 1'b0;
            for (k = 0; k < 78; k = k + 1) begin
                low_io[k] = 8'h00;
            end
            for (k = 0; k < 128; k = k + 1) begin
                low_io1[k] = 8'h00;
            end
            // The RTC ($40-$7F) and the master's internal RAM ($80-$FF)
            // are battery-backed: a reset keeps them, as on the HX-20.
            for (k = 0; k < 128; k = k + 1) begin
                low_ram1[k] = 8'h00;
            end
            for (k = 0; k < 8; k = k + 1) begin
                key_matrix[k] = 10'h000;
            end
            // Default DIP charset bits (US) when host keyboard matrix is not active.
            key_matrix[0][9] = 1'b1;
            key_matrix[1][9] = 1'b1;
            key_matrix[2][9] = 1'b1;
            low_io[7'h14] <= 8'h40;
            low_io[7'h02] <= 8'hF8;
            low_io[7'h08] <= 8'h00;
            low_io[7'h0B] <= 8'hFF;
            low_io[7'h0C] <= 8'hFF;
            low_io1[7'h14] <= 8'h40;
            low_io1[7'h02] <= 8'h00;
            low_io1[7'h08] <= 8'h00;
            low_io1[7'h0B] <= 8'hFF;
            low_io1[7'h0C] <= 8'hFF;
            slv_prn_ts_in <= 1'b1;
            slv_prn_rs_in <= 1'b1;
            slv_prn_pulse_ctr <= 9'd0;
            slv_prn_head_pos <= 8'd0;
            slv_cas_in <= 1'b0;
            slv_rs232_in <= 1'b1;
            for (fb_i = 0; fb_i < 80; fb_i = fb_i + 1) begin
                lcd_fb[fb_i] = 8'h20;
            end
            for (c = 0; c < 6; c = c + 1) begin
                lcd_ptr[c] = 7'd0;
                lcd_cmd64_seen[c] = 1'b0;
                lcd_cmd63_seen[c] = 1'b0;
                lcd_direct_col[c] = 6'd0;
                lcd_direct_row_base[c] = 4'd0;
                lcd_direct_pending[c] = 1'b0;
            end
        end else begin
            // Battery-backed RAM file restore (CPUs held meanwhile).
            if (bk_we && !bk_main) begin
                if (bk_addr >= 15'h0040 && bk_addr < 15'h004E)
                    clock_regs[bk_addr[3:0]] <= bk_wdata;
                else if (bk_addr >= 15'h004E && bk_addr < 15'h0080)
                    low_sys_ram[bk_addr[5:0] - 6'd14] <= bk_wdata;
                else if (bk_addr >= 15'h0080)
                    low_ram[bk_addr[6:0]] <= bk_wdata;
            end
`ifndef SYNTHESIS
            if (bk_we && bk_main) ram[ram_addr_b] <= bk_wdata;
`elsif HX20_SYNTHSIM
            if (bk_we && bk_main) ram[ram_addr_b] <= bk_wdata;
`endif
`ifndef SYNTHESIS
            if (ioctl_download && ioctl_wr) begin
                case (ioctl_slot_now)
                    3'd0: if (ioctl_addr < 27'd8192) rom0[ioctl_addr[12:0]] <= ioctl_dout;
                    3'd1: if (ioctl_addr < 27'd8192) rom1[ioctl_addr[12:0]] <= ioctl_dout;
                    3'd2: if (ioctl_addr < 27'd8192) rom2[ioctl_addr[12:0]] <= ioctl_dout;
                    3'd3: if (ioctl_addr < 27'd8192) rom3[ioctl_addr[12:0]] <= ioctl_dout;
                    3'd4: if (ioctl_addr < 27'd4096) secrom[ioctl_addr[11:0]] <= ioctl_dout;
                    default: begin
                    end
                endcase
            end
`endif


                if (cpu_bus_ce) begin
                // The HD6301 timers live in the CPU cores (hd6301_timer) and
                // count real E cycles. Their output compare pins drive P21.
                if (tout0_strobe) low_io[16'h0003][1] <= tout0;
                if (tout1_strobe) low_io1[16'h0003][1] <= tout1;
            // Tape deck: request the next WAV sample per elapsed slave E
            // cycle while the motor runs (the E clock keeps running while the
            // slave sleeps).
            if (e_bus_ce) begin : tape_deck_block
                reg [20:0] tape_acc_n;
                tape_acc_n = tape_acc + {4'd0, tape_rate};
                slave_cycles <= slave_cycles + 16'd1;
                // tape_step toggles once per sample to consume.
                if (tape_inserted && tape_motor) begin
                    if (tape_acc_n >= 21'd614400) begin
                        tape_acc  <= tape_acc_n - 21'd614400;
                        tape_step <= ~tape_step;
                    end else begin
                        tape_acc <= tape_acc_n;
                    end
                end
            end
            if (cpu_bus_ce) begin
                // Master P15: the keyboard interrupt line (low = request).
                low_io[16'h0002][5] <= ~irq_key;
                // Slave cassette input (P32/ICP1): the CAS1 deck's signal; low when
                // no tape plays (the deck's 'inserted' is only high while playing).
                // Printer timing/reset inputs on P17/P16 follow below.
                slv_cas_in <= tape_inserted & tape_level;
                // The secondary cassette ROM uses P20 ($03 bit0) for the
                // post-header sampled-data reader, while ICP1 sees the same
                // waveform through P32 above.
                slv_rs232_in <= 1'b1;
                if (!t2_bus_ce) begin
                    // printer timing counts the 1.2288 MHz time base
                end else if (low_io1[16'h0002][4] == 1'b0) begin
                    if (slv_prn_pulse_ctr == 9'd367) begin
                        slv_prn_pulse_ctr <= 9'd0;
                        slv_prn_ts_in <= ~slv_prn_ts_in;
                        slv_prn_rs_in <= (slv_prn_head_pos < 8'd72);
                        if (slv_prn_head_pos == 8'd251) begin
                            slv_prn_head_pos <= 8'd0;
                        end else begin
                            slv_prn_head_pos <= slv_prn_head_pos + 8'd1;
                        end
                    end else begin
                        slv_prn_pulse_ctr <= slv_prn_pulse_ctr + 9'd1;
                    end
                end else begin
                    slv_prn_pulse_ctr <= 9'd0;
                    slv_prn_ts_in <= 1'b1;
                    slv_prn_rs_in <= 1'b1;
                    slv_prn_head_pos <= 8'd0;
                end
            end
            krtn_lo_in <= krtn_matrix[7:0];
            krtn_hi_in <= krtn_matrix[9:8];
            // Model serial clock gate as read-cycle activity indicator.
            if (cpu_bus_ce) begin
                // Hex20-compatible LCD serial read stream on 0x0028 bit7.
                // Reads from 0x002A clock the serial transfer; after four setup
                // clocks, BUSY/SO exposes the selected LCD byte from bit7..bit0.
                if (lcd_serial_cycles_left != 14'd0) begin
                    if (lcd_clock_tick >= 4'd5 && lcd_clock_tick <= 4'd12) begin
                        busy_so_in <= lcd_cpu_q[4'd12 - lcd_clock_tick];
                    end else begin
                        busy_so_in <= 1'b1;
                    end
                    if (t2_bus_ce) lcd_serial_cycles_left <= lcd_serial_cycles_left - 14'd1;
                end else begin
                    busy_so_in <= 1'b1;
                end
            end
            // Each read bus cycle of $2A clocks the serial transfer once.
            if (e_bus_ce && ((rw0 && addr0 == 16'h002A) || (rw1 && addr1 == 16'h002A))) begin
                lcd_clock_tick <= lcd_clock_tick + 4'd1;
            end

            // CPU0 has priority when both CPUs write the same shared RAM address.
            if (e_bus_ce && !rw0) begin
                if (addr0 < 16'h0080) begin
                    // Input-only registers are ignored on write.
                    if (addr0 == 16'h0020) begin
                        ksc_out <= data_in0;
                    end else if (addr0 == 16'h0026) begin
                        control_26 <= data_in0;
                        lcd_cd <= data_in0[3];
                        lcd_chip_sel <= data_in0[2:0];
                    end else if (addr0 == 16'h002A || addr0 == 16'h002B) begin
                        // Keep the LCD data latch byte in low I/O space.
                        low_io[addr0] <= data_in0;
                    end else if (addr0 != 16'h0022 && addr0 != 16'h0028 && addr0 != 16'h002A && addr0 != 16'h002B) begin
                        if (addr0 >= 16'h0040 && addr0 <= 16'h004D) begin
                            clock_regs[addr0[3:0]] <= data_in0;
                        end else if (addr0 >= 16'h004E) begin
                            begin
                                low_sys_ram[addr0 - 16'h004E] <= data_in0;
                            end
                        end else if (addr0 == 16'h0002) begin
                            // HD6301 port writes are filtered by DDR masks.
                            low_io[16'h0002] <= (low_io[16'h0002] & ~low_io[16'h0000]) | data_in0;
                        end else if (addr0 == 16'h0003) begin
                            low_io[16'h0003] <= (low_io[16'h0003] & ~low_io[16'h0001]) | data_in0;
                        end else if (addr0 == 16'h0006) begin
                            low_io[16'h0006] <= (low_io[16'h0006] & ~low_io[16'h0004]) | data_in0;
                        end else if (addr0 == 16'h0007) begin
                            low_io[16'h0007] <= (low_io[16'h0007] & ~low_io[16'h0005]) | data_in0;
                        end else begin
                            low_io[addr0] <= data_in0;
                        end
                    end
                end else if (addr0 < 16'h0100) begin
                    low_ram[addr0[6:0]] <= data_in0;
                end else if (addr0 < 16'h4000 || (exp_ram && addr0 < 16'h8000)) begin
`ifndef SYNTHESIS
`elsif HX20_SYNTHSIM
`endif
`ifndef SYNTHESIS
                    ram[addr0[14:0]] <= data_in0;
`elsif HX20_SYNTHSIM
                    ram[addr0[14:0]] <= data_in0;
`endif
                end
            end

            if (e_bus_ce && !rw1) begin
                if (addr1 < 16'h0080) begin
                    if (addr1 == 16'h0002) begin
                        low_io1[16'h0002] <= (low_io1[16'h0002] & ~low_io1[16'h0000]) | data_in1;
                    end else if (addr1 == 16'h0003) begin
                        low_io1[16'h0003] <= (low_io1[16'h0003] & ~low_io1[16'h0001]) | data_in1;
                    end else if (addr1 == 16'h0006) begin
                        low_io1[16'h0006] <= (low_io1[16'h0006] & ~low_io1[16'h0004]) | data_in1;
                    end else if (addr1 == 16'h0007) begin
                        low_io1[16'h0007] <= (low_io1[16'h0007] & ~low_io1[16'h0005]) | data_in1;
                    end else if (addr1 == 16'h0026) begin
                        low_io1[addr1] <= data_in1;
                    end else begin
                        low_io1[addr1] <= data_in1;
                    end
                end else if (addr1 < 16'h0100) begin
                    low_ram1[addr1[6:0]] <= data_in1;
                end
            end

            // stream consumption. This avoids persistent remap beyond the
            // descriptor-stream phase while still fixing D7 compare windows
            // that observe transient 0x22 writes during LOAD parsing.
            // Mirror the firmware text buffer into a debug-friendly 4x20 shadow.
            if (e_bus_ce && !rw0 && addr0 >= 16'h0220 && addr0 < 16'h0270) begin
                lcd_fb[addr0[6:0] - 7'h20] <= data_in0;
            end
            lcd_w_en <= 1'b0;
            // Pixel set/clear read-modify-write, two clocks after the command
            // (LCD bytes are separate CPU stores, far further apart).
            if (lcd_rmw_go) begin
                lcd_rmw_go <= 1'b0;
                lcd_rmw_wr <= 1'b1;
            end
            if (lcd_rmw_wr) begin
                reg [7:0] rmw_v;
                rmw_v = lcd_cpu_q;
                rmw_v[lcd_rmw_bit] = lcd_rmw_set;
                lcd_w_en   <= 1'b1;
                lcd_w_addr <= lcd_rmw_addr;
                lcd_w_data <= rmw_v;
                lcd_shadow_valid <= 1'b1;
                lcd_rmw_wr <= 1'b0;
            end
            // LCD handling aligned with the working C reference (hex20):
            // each write to 0x002A is an immediate command/data byte.
            // Reads to 0x002A/0x002B are kept as idle-high bus behavior.
            begin
                reg       lcd_do;
                reg [7:0] lcd_byte;
                reg       lcd_from_cpu0;
                reg       lcd_from_cpu1;
                integer chip_idx;
                reg [7:0] cmdv;
                reg [7:0] datv;
                reg [6:0] addr_ptr;
                reg [6:0] pixel_ptr;
                reg [3:0] pixel_row;
                reg [4:0] pixel_row_sum;
                lcd_do = 1'b0;
                lcd_byte = 8'h00;
                lcd_from_cpu0 = (e_bus_ce && !rw0 && addr0 == 16'h002A);
                lcd_from_cpu1 = (e_bus_ce && !rw1 && addr1 == 16'h002A);

                // Use deterministic arbitration when both CPUs hit LCDIF (0x002A)
                // in the same cycle. Match shared RAM policy: CPU0 wins.
                if (lcd_from_cpu0) begin
                    lcd_do = 1'b1;
                    lcd_byte = data_in0;
                end
                if (!lcd_from_cpu0 && lcd_from_cpu1) begin
                    lcd_do = 1'b1;
                    lcd_byte = data_in1;
                end
                if (lcd_do && lcd_chip_sel >= 3'd1 && lcd_chip_sel <= 3'd6) begin
                    chip_idx = {29'd0, lcd_chip_sel} - 32'd1;
                    if (lcd_cd) begin
                        cmdv = lcd_byte;
                        // 0x64/0x63 arm "next byte is DDRAM address" (write/read).
                        if (cmdv == 8'h64) begin
                            lcd_cmd64_seen[chip_idx] <= 1'b1;
                            lcd_cmd63_seen[chip_idx] <= 1'b0;
                        end else if (cmdv == 8'h63) begin
                            lcd_cmd63_seen[chip_idx] <= 1'b1;
                            lcd_cmd64_seen[chip_idx] <= 1'b0;
                        end else if (lcd_cmd64_seen[chip_idx] || lcd_cmd63_seen[chip_idx]) begin
                            addr_ptr = lcd_ptr[chip_idx];
                            if (cmdv >= 8'h80 && cmdv <= 8'hA7) begin
                                addr_ptr = cmdv[6:0];
                                lcd_ptr[chip_idx] <= cmdv[6:0];
                            end else if (cmdv >= 8'hC0 && cmdv <= 8'hE7) begin
                                addr_ptr = cmdv[6:0];
                                lcd_ptr[chip_idx] <= cmdv[6:0];
                            end
                            if (lcd_cmd63_seen[chip_idx]) begin
                                lcd_serial_cycles_left <= 14'd10000;
                                lcd_serial_chip <= chip_idx[2:0];
                                lcd_serial_ptr <= addr_ptr;
                                lcd_clock_tick <= 4'd0;
                            end
                            lcd_cmd64_seen[chip_idx] <= 1'b0;
                            lcd_cmd63_seen[chip_idx] <= 1'b0;
                        end else if (lcd_direct_pending[chip_idx]) begin
                            pixel_row = lcd_direct_row_base[chip_idx];
                            if (cmdv >= 8'h40 && cmdv <= 8'h5C) begin
                                pixel_row_sum = {1'b0, lcd_direct_row_base[chip_idx]} + {2'b00, cmdv[4:2]};
                                pixel_row = pixel_row_sum[3:0];
                                pixel_ptr = {1'b0, lcd_direct_col[chip_idx][5:0]};
                                if (pixel_row[3]) pixel_ptr = pixel_ptr + 7'd64;
                                lcd_rmw_go   <= 1'b1;
                                lcd_rmw_addr <= {chip_idx[2:0], pixel_ptr};
                                lcd_rmw_bit  <= pixel_row[2:0];
                                lcd_rmw_set  <= 1'b1;
                            end else if (cmdv >= 8'h20 && cmdv <= 8'h3C) begin
                                pixel_row_sum = {1'b0, lcd_direct_row_base[chip_idx]} + {2'b00, cmdv[4:2]};
                                pixel_row = pixel_row_sum[3:0];
                                pixel_ptr = {1'b0, lcd_direct_col[chip_idx][5:0]};
                                if (pixel_row[3]) pixel_ptr = pixel_ptr + 7'd64;
                                lcd_rmw_go   <= 1'b1;
                                lcd_rmw_addr <= {chip_idx[2:0], pixel_ptr};
                                lcd_rmw_bit  <= pixel_row[2:0];
                                lcd_rmw_set  <= 1'b0;
                            end
                            lcd_direct_pending[chip_idx] <= 1'b0;
                        end else if (cmdv >= 8'h80 && cmdv <= 8'hA7) begin
                            lcd_direct_col[chip_idx] <= cmdv[5:0];
                            lcd_direct_row_base[chip_idx] <= 4'd0;
                            lcd_direct_pending[chip_idx] <= 1'b1;
                        end else if (cmdv >= 8'hC0 && cmdv <= 8'hE7) begin
                            lcd_direct_col[chip_idx] <= cmdv[5:0];
                            lcd_direct_row_base[chip_idx] <= 4'd8;
                            lcd_direct_pending[chip_idx] <= 1'b1;
                        end
                    end else begin
                        datv = lcd_byte;
                        lcd_w_en   <= 1'b1;
                        lcd_w_addr <= {chip_idx[2:0], lcd_ptr[chip_idx]};
                        lcd_w_data <= datv;
                        lcd_shadow_valid <= 1'b1;
                        lcd_ptr[chip_idx] <= lcd_ptr[chip_idx] + 7'd1;
                    end
                end
            end
            end

        end
    end


    // Battery-backed RAM file reads (hx20_backup). The RAM's port B has a
    // registered output (two clocks), so the register path gets the same
    // delay; bk_rdata is valid three clocks after bk_addr.
    reg  [7:0]  bk_reg_q, bk_reg_q2;
    reg         bk_main_q, bk_main_q2;
`ifndef SYNTHESIS
    reg  [7:0]  bk_ram_q, bk_ram_q2;
`endif
    always @(posedge clk) begin
        bk_main_q  <= bk_main;
        bk_main_q2 <= bk_main_q;
        if (bk_addr < 14'h0040)      bk_reg_q <= 8'h00;
        else if (bk_addr < 14'h004E) bk_reg_q <= clock_regs[bk_addr[3:0]];
        else if (bk_addr < 14'h0080) bk_reg_q <= low_sys_ram[bk_addr[5:0] - 6'd14];
        else                         bk_reg_q <= low_ram[bk_addr[6:0]];
        bk_reg_q2 <= bk_reg_q;
`ifndef SYNTHESIS
        bk_ram_q  <= ram[ram_addr_b];
        bk_ram_q2 <= bk_ram_q;
        bk_rdata  <= bk_main_q2 ? bk_ram_q2 : bk_reg_q2;
`else
        bk_rdata  <= bk_main_q2 ? ram_q_b : bk_reg_q2;
`endif
    end

endmodule
