# DFM review: coolant expansion tank

Status: OK = done in CAD. OPEN = must be solved before tooling.

## Injection moulding, tank halves (PP-H)

| Check | Current design | Status |
|---|---|---|
| Wall thickness | 4.5 mm nominal, uniform; needed for strength at 110 °C | OK, but thick for PP: long cycle and sink risk |
| Cooling time | about 36 s estimated for 4.5 mm | Estimate only |
| Draft, body | 1° inside and outside | OK |
| Draft, outlet, nipple, sensor boss, bores | 0.5° | OK; raise to 1° if the toolmaker asks |
| Draft, neck outside, flange edge, lugs | none | OPEN: add 0.5° to 1° |
| Pull direction | outlet, nipple, boss and neck all follow the tank axis | OK, no side cores for these bores |
| Neck thread M52x3 (outside) | undercut | Needs a split insert |
| Hose bead Ø27 on Ø24 | undercut | Needs a split insert, or stripping if the toolmaker agrees |
| Corner radii | R8 and R4 at neck, R6 and R3 at outlet, R3 at flange, R2 at bosses | OK |
| Thick spots | neck root, flange root, lug joint (8 mm) | OPEN: check for sink and voids in a moulding simulation |
| Clamp area | about 246 cm² per half | About 75 to 125 t by rule of thumb |
| Gate | not defined | OPEN: keep weld lines away from the neck root |

## Injection moulding, cap (PA6)

| Check | Current design | Status |
|---|---|---|
| Wall | 5.6 mm | OPEN: too thick, about 56 s cooling. Core out to about 3 mm with ribs |
| Internal thread | M52x3, 14 mm deep | Needs an unscrewing core |
| Moisture and glycol | PA6 absorbs water and changes size | OPEN: compare with a glycol-resistant PA66 grade |
| Valve and seal | not modelled | OPEN |

## Vibration welding

| Check | Current design | Status |
|---|---|---|
| Weld plane | flat, 172 mm outside, 141 mm inside | OK |
| Average weld stress at proof | 3279 N over 7621 mm² = 0.43 MPa, bending not included | Low, but test it: welds are weaker than the base material |
| Same material on both sides | PP-H to PP-H | OK |
| Weld bead and flash trap | not modelled; the flange faces simply touch | OPEN: add a bead and a flash groove |
| Material melted in welding | no allowance on the flange | OPEN: add it to the flange height |
| Fixture | 5 mm flange, 11 mm wide, gives a clamping edge | OK; confirm clearance for the weld movement |

## Tolerances

General: ISO 20457, tolerance group TG6 (agree the group and the edition with the moulder).

| Feature | Tolerance | Why |
|---|---|---|
| Wall 4.5 | ±0.3 | Sets the stress. At 4.2 mm the stress rises about 7 % in plain wall |
| Flange Ø172 | ±0.6 | Fits the weld fixture |
| Flange 5 | ±0.2 | Even weld pressure |
| Weld face flatness | 0.3 max | Leak-tight weld |
| Sensor bore Ø12 | ±0.1 | Seal fit |
| Lug holes Ø10 at 95 | ±0.2 and ±0.4 | Mounting |

## Tests before release

1. Leak test on every tank.
2. Proof test: 0.21 MPa at 110 °C for 1 h.
3. Burst test on welded samples.
4. Pressure cycling with hot coolant.
5. Cut sections through the neck root and weld to look for voids.
