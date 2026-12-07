source common.tcl
set_propagated_clock [all_clocks]
set_routing_layers -signal M2-M7 -clock M4-M7
set_global_routing_layer_adjustment M2-M7 0.25

# Plan the routes first, so repair sees realistic wires
global_route
estimate_parasitics -global_routing
report_worst_slack -max
repair_timing -setup -setup_margin 30
detailed_placement
check_placement -verbose
global_connect
report_design_area
write_db 04d_repair.odb
