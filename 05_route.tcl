source common.tcl
set_propagated_clock [all_clocks]
set_thread_count [exec nproc]

# Signals on M2-M7, clock on M4 and above, where resistance is lower
set_routing_layers -signal M2-M7 -clock M4-M7
set_global_routing_layer_adjustment M2-M7 0.25

global_route -guide_file route.guide -verbose
puts "=== AFTER GLOBAL ROUTE ==="
estimate_parasitics -global_routing
report_worst_slack -max
report_worst_slack -min

detailed_route -output_drc 05_route_drc.rpt

filler_placement {DECAPx10_ASAP7_75t_R DECAPx6_ASAP7_75t_R DECAPx4_ASAP7_75t_R
  DECAPx2_ASAP7_75t_R DECAPx1_ASAP7_75t_R FILLER_ASAP7_75t_R FILLERxp5_ASAP7_75t_R}
global_connect
check_placement -verbose
report_design_area
write_db 05_route.odb
write_def 05_route.def
write_verilog 05_route.v
