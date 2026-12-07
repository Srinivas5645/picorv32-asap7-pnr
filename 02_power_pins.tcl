read_db 01_floorplan.odb

tapcell -distance 25 -tapcell_master TAPCELL_ASAP7_75t_R \
  -endcap_master TAPCELL_ASAP7_75t_R

# 7nm uses VDD and VSS
add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
global_connect

# Two rail layers, then thin straps close together
set_voltage_domain -name CORE -power VDD -ground VSS
define_pdn_grid -name grid -voltage_domains CORE -pins {M6}
add_pdn_stripe -grid grid -layer M1 -width 0.018 -followpins
add_pdn_stripe -grid grid -layer M2 -width 0.018 -followpins
add_pdn_stripe -grid grid -layer M5 -width 0.12  -spacing 0.072 -pitch 5.4 -offset 0.300
add_pdn_stripe -grid grid -layer M6 -width 0.288 -spacing 0.096 -pitch 5.4 -offset 0.513
add_pdn_connect -grid grid -layers {M1 M2}
add_pdn_connect -grid grid -layers {M2 M5}
add_pdn_connect -grid grid -layers {M5 M6}
pdngen

proc pins {pattern} {
  set found {}
  foreach p [[ord::get_db_block] getBTerms] {
    if {[string match $pattern [$p getName]]} { lappend found [$p getName] }
  }
  return $found
}
set_io_pin_constraint -region right:* -pin_names [pins mem_*]
set_io_pin_constraint -region left:*  -pin_names [pins pcpi_*]
place_pins -hor_layers M4 -ver_layers M5
write_db 02_power_pins.odb
