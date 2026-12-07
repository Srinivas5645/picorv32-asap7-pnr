foreach lib [glob kit/lib/*_$::env(C).lib] { read_liberty $lib }
read_db 03b_place.odb
read_sdc picorv32.sdc
source kit/setRC.tcl
estimate_parasitics -placement
puts "=== $::env(C) ==="
report_worst_slack -max
