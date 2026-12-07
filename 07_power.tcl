source common.tcl
create_clock -name clk -period $::env(P) [get_ports clk]
set_propagated_clock [all_clocks]
read_spef 06.spef
puts "=== POWER, period $::env(P) ps ==="
report_power
