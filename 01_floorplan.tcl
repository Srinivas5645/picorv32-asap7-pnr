# Your decisions
set util   45
set aspect 1.0
set margin 1

# Load: five library files now, so use a loop
read_lef kit/tech.lef
read_lef kit/cells.lef
foreach lib [glob kit/lib/*_TT.lib] { read_liberty $lib }
read_verilog picorv32_7nm.v
link_design picorv32

# Run: 7nm site name and 7nm tracks
initialize_floorplan -utilization $util -aspect_ratio $aspect \
  -core_space $margin -site asap7sc7p5t
source kit/make_tracks.tcl

# Check and save
report_design_area
write_db 01_floorplan.odb
