foreach lib [glob kit/lib/*_SS.lib] { read_liberty $lib }
read_db 02_power_pins.odb
read_sdc picorv32.sdc
source kit/setRC.tcl
set_dont_use {*x1p*_ASAP7* *xp*_ASAP7* SDF* ICG*}

set density 0.60
global_placement -density $density
estimate_parasitics -placement
set_max_transition 160 [current_design]
repair_design -cap_margin 20
detailed_placement
check_placement -verbose

estimate_parasitics -placement
report_worst_slack -max
report_tns
report_checks -path_delay max > 03_setup.rpt
report_design_area
write_db 03_place.odb
