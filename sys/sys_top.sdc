# Specify root clocks
create_clock -period "50.0 MHz"  [get_ports FPGA_CLK1_50]
create_clock -period "50.0 MHz"  [get_ports FPGA_CLK2_50]
create_clock -period "50.0 MHz"  [get_ports FPGA_CLK3_50]
create_clock -period "100.0 MHz" [get_pins -compatibility_mode *|h2f_user0_clk] 
create_clock -period "100.0 MHz" [get_pins -compatibility_mode spi|sclk_out] -name spi_sck
create_clock -period "10.0 MHz"  [get_pins -compatibility_mode hdmi_i2c|out_clk] -name hdmi_sck

derive_pll_clocks
derive_clock_uncertainty

# Decouple different clock groups (to simplify routing)
set_clock_groups -exclusive \
   -group [get_clocks { pll_hdmi|pll_hdmi_inst|altera_pll_i|*[0].*|divclk}] \
   -group [get_clocks { pll_audio|pll_audio_inst|altera_pll_i|*[0].*|divclk}] \
   -group [get_clocks { spi_sck}] \
   -group [get_clocks { hdmi_sck}] \
   -group [get_clocks { *|h2f_user0_clk}] \
   -group [get_clocks { FPGA_CLK1_50 }] \
   -group [get_clocks { FPGA_CLK2_50 }] \
   -group [get_clocks { FPGA_CLK3_50 }]

set_false_path -from [get_ports {KEY*}]
set_false_path -from [get_ports {BTN_*}]
set_false_path -to   [get_ports {LED_*}]
set_false_path -to   [get_ports {VGA_*}]
set_false_path -from [get_ports {VGA_EN}]
set_false_path -to   [get_ports {AUDIO_SPDIF}]
set_false_path -to   [get_ports {AUDIO_L}]
set_false_path -to   [get_ports {AUDIO_R}]
set_false_path -from {get_ports {SW[*]}}
set_false_path -to   {cfg[*]}
set_false_path -from {cfg[*]}
set_false_path -from {VSET[*]}
set_false_path -to   {wcalc[*] hcalc[*]}
set_false_path -to   {hdmi_width[*] hdmi_height[*]}
set_false_path -to   {deb_* btn_en btn_up}

set_multicycle_path -to {*_osd|osd_vcnt*} -setup 2
set_multicycle_path -to {*_osd|osd_vcnt*} -hold 1

set_false_path -to   {*_osd|v_cnt*}
set_false_path -to   {*_osd|v_osd_start*}
set_false_path -to   {*_osd|v_info_start*}
set_false_path -to   {*_osd|h_osd_start*}
set_false_path -from {*_osd|v_osd_start*}
set_false_path -from {*_osd|v_info_start*}
set_false_path -from {*_osd|h_osd_start*}
set_false_path -from {*_osd|rot*}
set_false_path -from {*_osd|dsp_width*}
set_false_path -to   {*_osd|half}

set_false_path -to   {WIDTH[*] HFP[*] HS[*] HBP[*] HEIGHT[*] VFP[*] VS[*] VBP[*]}
set_false_path -from {WIDTH[*] HFP[*] HS[*] HBP[*] HEIGHT[*] VFP[*] VS[*] VBP[*]}
set_false_path -to   {FB_BASE[*] FB_BASE[*] FB_WIDTH[*] FB_HEIGHT[*] LFB_HMIN[*] LFB_HMAX[*] LFB_VMIN[*] LFB_VMAX[*]}
set_false_path -from {FB_BASE[*] FB_BASE[*] FB_WIDTH[*] FB_HEIGHT[*] LFB_HMIN[*] LFB_HMAX[*] LFB_VMIN[*] LFB_VMAX[*]}
set_false_path -to   {vol_att[*] scaler_flt[*] led_overtake[*] led_state[*]}
set_false_path -from {vol_att[*] scaler_flt[*] led_overtake[*] led_state[*]}
set_false_path -from {aflt_* acx* acy* areset*}
set_false_path -from {arx* ary*}
set_false_path -from {vs_line*}
set_false_path -from {ColorBurst_Range* PhaseInc* pal_en cvbs yc_en}

set_false_path -from {ascal|o_ihsize*}
set_false_path -from {ascal|o_ivsize*}
set_false_path -from {ascal|o_format*}
set_false_path -from {ascal|o_hdown}
set_false_path -from {ascal|o_vdown}
set_false_path -from {ascal|o_hmin* ascal|o_hmax* ascal|o_vmin* ascal|o_vmax* ascal|o_vrrmax* ascal|o_vrr}
set_false_path -from {ascal|o_hdisp* ascal|o_vdisp*}
set_false_path -from {ascal|o_htotal* ascal|o_vtotal*}
set_false_path -from {ascal|o_hsstart* ascal|o_vsstart* ascal|o_hsend* ascal|o_vsend*}
set_false_path -from {ascal|o_hsize* ascal|o_vsize*}

set_false_path -from {mcp23009|flg_*}
set_false_path -to   {sysmem|fpga_interfaces|clocks_resets|f2h*}

# The HX-20 CPU cores advance only on e_ce (614.4 kHz, every fourth cpu_ce);
# the memory side commits their bus cycle on e_bus_ce, two cpu_ce later, and
# the core takes read data at the next e_ce: each path spans at least one
# cpu_ce period (2.4576 MHz), 20 or 21 cycles of FPGA_CLK2_50. Apply multicycle timing to the actual
# synthesized HD6301 core hierarchy, including the regfile, and to the subset of
# shared-memory state that is explicitly updated only under cpu_ce. Do not apply
# this to the whole shared-memory hierarchy because it also contains genuinely
# 50 MHz video/loader/peripheral logic.
set hx20_ce_regs [get_registers *|HX20_top_mister:core|hd6301:cpu0|hd6301_cyc:cpu_core|*]
set hx20_ce_regs [add_to_collection $hx20_ce_regs [get_registers *|HX20_top_mister:core|hd6301:cpu1|hd6301_cyc:cpu_core|*]]

set hx20_ce_mem_regs [get_registers *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|low_io[*]]
foreach pat {
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|low_io1[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|low_ram[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|low_ram1[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|low_sys_ram[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|clock_regs[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|boot_patch_mem[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_ptr[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_cmd64_seen[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_cmd63_seen[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_direct_col[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_direct_row_base[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_direct_pending[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_cd
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_chip_sel[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|busy_so_in
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|irq_key_pending
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|key_any_prev
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|rtc_irq_div[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|cpu0_state_prev[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|cpu1_state_prev[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|cpu0_last_opcode[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|cpu1_last_opcode[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|cpu0_last_opcode_valid
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|cpu1_last_opcode_valid
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_rdrf_clear_armed0
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_rdrf_clear_armed1
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_rdrf_clear_pending0
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_rdrf_clear_pending1
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|tcsr_ocf_clear_armed0
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|tcsr_ocf_clear_armed1
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|frc_latch_valid0
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|frc_latch_valid1
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|frc_latch0[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|frc_latch1[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_serial_cycles_left[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_serial_chip[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_serial_ptr[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_clock_tick[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_tx_pending0
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_tx_pending1
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_tx_data0[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|serial_tx_data1[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|slv_prn_ts_in
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|slv_prn_rs_in
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|slv_prn_pulse_ctr[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|slv_prn_head_pos[*]
} {
    set hx20_ce_mem_regs [add_to_collection $hx20_ce_mem_regs [get_registers $pat]]
}
set hx20_ce_regs [add_to_collection $hx20_ce_regs $hx20_ce_mem_regs]

if { [get_collection_size $hx20_ce_regs] > 0 } {
    set_multicycle_path -setup 20 -from $hx20_ce_regs -to $hx20_ce_regs
    set_multicycle_path -hold 19 -from $hx20_ce_regs -to $hx20_ce_regs
}
