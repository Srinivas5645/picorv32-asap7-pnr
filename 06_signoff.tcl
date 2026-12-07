source common.tcl
set_propagated_clock [all_clocks]
define_process_corner -ext_model_index 0 X
extract_parasitics -ext_model_file kit/rcx_patterns.rules
write_spef 06.spef
read_spef 06.spef

puts "=== CORNER $::env(C) ==="
report_clock_skew
report_worst_slack -max
report_worst_slack -min
report_tns
report_checks -path_delay max > 06_setup_$::env(C).rpt
report_checks -path_delay min > 06_hold_$::env(C).rpt
report_check_types -max_slew -max_capacitance -violators > 06_drv_$::env(C).rpt
