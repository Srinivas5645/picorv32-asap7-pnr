source common.tcl
set_propagated_clock [all_clocks]
estimate_parasitics -placement
repair_timing -hold -hold_margin 2
detailed_placement
check_placement -verbose
global_connect
write_db 04b_hold.odb
