# PicoRV32 RISC-V core at 1 GHz on ASAP7 (academic 7nm)

Physical implementation of the [PicoRV32](https://github.com/YosysHQ/picorv32) RISC-V CPU core on ASAP7, an academic 7nm FinFET kit. Synthesis uses Yosys, and place and route is run stage by stage in OpenROAD with Tcl scripts. Setup and hold are met at 1 GHz in the slow, typical and fast corners with extracted parasitics.

ASAP7 is a predictive kit for research and teaching. It is not a foundry process and cannot be manufactured.

![Routed layout](images/Final_Layout_Project_2.png)

## Results

| Metric | Result |
|---|---|
| Clock | 1 GHz (1000 ps) |
| Die size | about 58 x 58 um |
| Cell area | 1,542 um2 |
| Router DRC violations | 0 |
| Power at 1 GHz (typical corner, default activity) | 13.0 mW |

| Corner | Setup slack | Hold slack | Slew/cap violations |
|---|---|---|---|
| Slow (0.63V) | +5.7 ps | +14.9 ps | 0 |
| Typical (0.70V) | +282 ps | +46.0 ps | 0 |
| Fast (0.77V) | +362 ps | +29.6 ps | 0 |

Hold is tightest in the slow corner here, not the fast one, so hold was checked in every corner.

## How timing was closed

Slow-corner setup slack at 1 GHz:

| Step | Setup slack |
|---|---|
| First placement | -1,018 ps |
| Speed-focused synthesis, then placement | -210 ps |
| Setup repair | -2 ps |
| Clock tree synthesis and repair | +14 ps |
| Routing, with extracted wires | -23 ps |
| Repair using global routes, then reroute | +5.7 ps |

- **Logic depth:** the first critical path had about 25 gates in series, mostly ORs. Upsizing cells could not fix that, so synthesis was changed to a speed-focused ABC recipe. Placed area after setup repair grew by about 4%.
- **Wire estimates:** timing passed after CTS but failed once real routes were used. Repairing with global route parasitics, then routing again, recovered it.

## Layout

**Power grid:** M1 and M2 rails (red), M5 straps (pink), M6 straps (blue)

![Power grid close-up](images/Power_Grid_Zoom.png)

**Placed standard cells, before CTS**

![Placed cells close-up](images/Cells_Zoom.png)

## Compared with the 130nm version

The same CPU was also implemented on [SkyWater 130nm](https://github.com/Srinivas5645/picorv32-sky130-pnr).

| | SKY130 (130nm) | ASAP7 (7nm) |
|---|---|---|
| Clock met in all corners | 40 MHz | 1 GHz |
| Cell area | 109,484 um2 | 1,542 um2 |
| Power at 40 MHz | 8.0 mW | 0.52 mW |
| Total leakage | 0.08 uW | 1.6 uW |
| Energy per clock cycle | about 200 pJ | about 13 pJ |
| Hold buffers added | 1,082 | 0 |

This is not a pure node comparison. The 7nm netlist was synthesised for speed and the 130nm one was not, the 130nm version used a larger hold margin, and the 130nm clock was not pushed to its limit.

## Scripts

| File | Stage |
|---|---|
| `00_synth.ys`, `speed.abc` | Yosys synthesis and the speed recipe |
| `picorv32.sdc` | Timing constraints, in ps and fF |
| `01_floorplan.tcl` | Die, core, rows and tracks |
| `02_power_pins.tcl` | Tap cells, power grid and pins |
| `03_place.tcl`, `03b_setup.tcl` | Placement, then setup repair |
| `04_cts.tcl`, `04b_hold.tcl`, `04c_setup.tcl` | Clock tree, then hold and setup repair |
| `04d_grt_repair.tcl` | Setup repair using global routes |
| `05_route.tcl` | Routing and fillers |
| `06_signoff.tcl` | Parasitic extraction and timing, run once per corner |
| `07_power.tcl` | Power |
| `common.tcl`, `check.tcl`, `corner.tcl` | Shared setup and timing checks |

The kit is not stored here. The scripts expect it in `kit/`, copied from the ASAP7 platform in [OpenROAD-flow-scripts](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts/tree/master/flow/platforms/asap7).

## Limitations

- Only the router's own DRC check was run. Separate DRC and LVS have not been done.
- One set of wire parasitics is used for all three corners.
- Power uses default switching activity, not a real workload.
- IR drop has not been analysed.

## Credits

- CPU design: [PicoRV32](https://github.com/YosysHQ/picorv32) by Claire Xenia Wolf, ISC licence
- Process kit: ASAP7, from Arizona State University with Arm
- Tools: Yosys, OpenROAD
- The scripts and this README were developed with help from an AI assistant (Claude)

**Author:** Srinivas Narasimhan Kaushik
