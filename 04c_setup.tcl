source common.tcl
set_propagated_clock [all_clocks]
estimate_parasitics -placement
repair_timing -setup -setup_margin 10
detailed_placement
check_placement -verbose
global_connect
write_db 04c_setup.odb
