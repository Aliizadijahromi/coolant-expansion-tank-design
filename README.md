# Coolant Expansion Tank: Mechanical Design

A pressurised coolant expansion tank in polypropylene: two injection-moulded halves joined by vibration welding, with a threaded PA6 cap. Designed, simulated and drawn in SOLIDWORKS 2026.

| Tank | Section |
|---|---|
| ![Tank](media/tank_iso.png) | ![Section](media/tank_section_front.png) |

**Status:** concept design complete (December 2026), not built or tested

## Requirements I set

| Item | Value |
|---|---|
| Service pressure | 0.14 MPa (1.4 bar) gauge |
| Proof pressure | 0.21 MPa (1.5 x service) |
| Peak coolant temperature | 110 °C |
| Internal volume | about 1.9 L, filled to the top |
| Mass, empty | 450 g with cap (CAD value) |
| Size | 235.6 mm high, 220 mm over the lugs |

## How the design changed

| Step | Problem found | Change |
|---|---|---|
| 1 | 3 mm wall: hoop stress 5.14 MPa at proof pressure, above the 4.96 MPa limit (1 h, 110 °C) | Wall raised to 4.5 mm: 3.40 MPa |
| 2 | First FEA: 8.07 MPa at the neck root | Crown radius 110 to 82 mm, neck root radius 3 to 8 mm, inner edge R4 |
| 3 | 6.27 MPa between the neck and the vapour nipple | Nipple moved from 44 to 52 mm off centre |
| 4 | Final: 4.20 MPa on the tank body | Accepted: safety factor 1.18 for a 1 h proof test at 110 °C |

First version, 8.07 MPa at the neck root:

![First version](simulation/stress_first_version.png)

Final version:

![Final version](simulation/stress_final_iso.png)

The final plot shows a maximum of 5.03 MPa. That point is on the edge of a mounting hole, where the model is held rigidly, so it is an effect of the fixture and not of the pressure. The highest value found on the neck, crown and nipple faces is 4.20 MPa.

## Hand calculation against FEA (proof pressure)

| Location | Hand | FEA (von Mises) | Difference |
|---|---|---|---|
| Crown, sphere pr/2t | 1.86 MPa | 1.96 MPa | +5 % |
| Side wall, cylinder, von Mises | 2.94 MPa | 2.84 MPa | -3 % |

## FEA setup

![Loads and fixtures](simulation/loads_and_fixtures.png)

- Linear static, solid second-order tetrahedra, 2.8 mm maximum and 0.8 mm minimum size, 314,967 nodes, 189,560 elements.
- 0.21 MPa on the inner faces, plus 392 N on the neck end for the cap thrust.
- Both lug holes fixed. The two halves are bonded over the whole weld flange. The cap is not in the analysis.
- The small nipple and sensor bores are not pressurised.
- Mesh check: 4 mm and 2.8 mm meshes gave 6.26 and 6.27 MPa at the same critical area. A small inner-edge radius was added between those two runs.
- Material: PP-H, E = 1300 MPa and yield 33 MPa at 23 °C (Hostalen PP H1850 datasheet), Poisson ratio 0.42.

| Mesh | Displacement (23 °C stiffness) |
|---|---|
| ![Mesh](simulation/mesh.png) | ![Displacement](simulation/displacement_final.png) |

## Limits of this work

- Nothing has been built or tested.
- The 110 °C strength (4.96 MPa for 1 h) is extrapolated from the ISO 15494 PP-H reference curve. It needs real supplier data.
- At service pressure the peak scales to 2.80 MPa. The same curve gives 3.10 MPa for 100 h and 2.46 MPa for 1000 h at 110 °C, so the tank is **not** shown to survive 1000 h at a constant 110 °C. At 95 °C the 1000 h value is 3.58 MPa, a factor of 1.28.
- Displacement (0.25 mm maximum) uses the 23 °C stiffness. PP is much softer when hot, so the real value will be larger.
- Weld strength, pressure cycling, vibration, coolant ageing and burst are not covered.
- The cap has no pressure valve or seal, and the threads are cosmetic in CAD.

## Files

- `cad/`: SOLIDWORKS parts, assembly and drawings, plus a STEP file of the assembly
- `drawings/`: PDF drawings of [the assembly with BOM](drawings/expansion_tank_assembly.pdf), [upper half](drawings/tank_upper.pdf), [lower half](drawings/tank_lower.pdf) and [cap](drawings/cap.pdf)
- `media/`: model images
- `simulation/`: loads, mesh, stress and displacement plots
- [`DFM.md`](DFM.md): moulding and welding review

The full FEA result file is in [`simulation/results/`](simulation/results/), split into two parts because of GitHub's file size limit. The steps to join and open it are in that folder. The study can also be run again from the assembly.

## Sources

- LyondellBasell, Hostalen PP H1850 datasheet
- INEOS, Engineering Properties of Polypropylene
- GF Piping Systems, PROGEF PP planning fundamentals (ISO 15494 reference curves)
- ISO 20457, Plastics moulded parts: tolerances and acceptance conditions
