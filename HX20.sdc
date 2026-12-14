# Timing constraints for the HX-20 core (the MiSTer framework's own are in
# sys/sys_top.sdc).
#
# The HX-20 CPU cores advance only on e_ce (614.4 kHz, every fourth cpu_ce);
# the memory side commits their bus cycle on e_bus_ce, two cpu_ce later, and
# the core takes read data at the next e_ce: each path spans at least one
# cpu_ce period (2.4576 MHz), 20 or 21 cycles of FPGA_CLK2_50. Apply multicycle
# timing to the synthesized HD6301 core hierarchy and to the subset of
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
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_ptr[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_cmd64_seen[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_cmd63_seen[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_direct_col[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_direct_row_base[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_direct_pending[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_cd
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_chip_sel[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|busy_so_in
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_serial_cycles_left[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_serial_chip[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_serial_ptr[*]
    *|HX20_top_mister:core|hx20_dual_bus:bus|hx20_memory_shared:mem|lcd_clock_tick[*]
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
