source common.tcl
set_propagated_clock [all_clocks]
estimate_parasitics -placement
puts "=== $::env(DB) $::env(C) ==="
report_clock_skew
report_worst_slack -max
report_worst_slack -min
report_design_area
