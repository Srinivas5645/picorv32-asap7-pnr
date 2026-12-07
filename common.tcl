foreach lib [glob kit/lib/*_$::env(C).lib] { read_liberty $lib }
read_db $::env(DB)
read_sdc picorv32.sdc
source kit/setRC.tcl
set_dont_use {*x1p*_ASAP7* *xp*_ASAP7* SDF* ICG*}
