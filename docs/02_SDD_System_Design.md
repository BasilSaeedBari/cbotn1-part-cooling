# 02 — System Design Document (SDD)

**Project:** CBotN1 Balanced Dual-Opposed 4020 Part-Cooling System (`Cooling_Duct_V2`)  
**Document ID:** `CBOTN1-SDD-002` | **Revision:** `2.0 (Final Verified Geometry)`  
**Master CAD File:** [Toolhead redesign.sc](../Toolhead%20redesign.sc)

---

## 1. Aerodynamic Research & Design Philosophy

The V2 architecture synthesizes proven CFD findings from **Dragon Burner v8** (OpenFOAM), **Armchair Heavy Industries A4T**, and **Voron Stealthburner**, adapted specifically to a **single side-mounted 4020 radial blower** (`392 mm²` internal bore, `115 Pa` static pressure):

1. **Contraction Ratio Sweet Spot (`2.59 : 1`):** Dual `18.0 × 4.2 mm` nozzle exits yield `151.2 mm²` combined exit area (`38.6%` of the `392 mm²` blower bore) — maximizing jet velocity (`~10–11 m/s`) while keeping the 4020 impeller in its high-efficiency operating knee.
2. **Strictly Monotonic Area Convergence (`dP/ds < 0`):** Every stage reduces area smoothly (`392 → 203 → 177 → 151 mm²`), sustaining a favorable pressure gradient that keeps boundary layers attached around compact bends.
3. **Zero-Twist Planar Decomposition (Eliminating V1 Self-Intersections):** Rather than twisting one 3D loft `90°` + `26°` simultaneously, every geometric fold occurs in **one orthogonal plane at a time**:
   - **Stage 0 & 1 (`XZ` + `XY` analytic extrusions):** 3-sided U-collar + smooth `R13.3 / R14.0` vertical-to-horizontal elbow.
   - **Stage 2 (Parallel-`YZ` rounded-rectangle lofts):** Twin swept arms along `-X` with strictly monotonic `X` stations (`0°` torsion → mathematically impossible to self-intersect).
   - **Stage 3 (Linear parallel-`YZ` tapered volute headers + analytic `YZ`-to-`X` nozzle chutes):** Constant-static-pressure tapered distribution headers feeding exact straight `26.5°` converging exit throats.

---

## 2. 4-Stage Geometry Breakdown & Area Progression

| Stage | Feature / Region | Coordinate Span (`mm`) | Internal Area (`mm²`) | Key Geometric & DfAM Properties |
|---|---|---|---|---|
| **Stage 0** | 3-Sided U-Collar + `Duct3rdEarTab` | `X: 36.00..57.55`, `Y: -20.05..+12.05`, `Z: 18.0..25.0` | `391.8` (bore) | `+0.25 mm`/side slip-fit (`28.5 × 19.5` pocket), `R20.35 mm` blower scroll relief on `+Y`, open `-X` sealed against `Top_Carriage_Mount` (`X = 35.8`), `Ø3.5 mm` lock tab at `(55.75..57.55, +17.5, +21.5)` flush on bed face |
| **Stage 1** | Converging `XZ` Elbow + Splitter Septum | `X: 30.86..57.55`, `Y: -16.40..+8.40`, `Z: 3.02..18.00` | `391.8 → 203.4` net | Outer back arc **`R_out = 13.30 mm`** (upward-facing on `+X` bed = `0°` overhang); inner ceiling arc **`R_in = 10.24 mm`** (`45.0° → 0°`, strictly self-supporting); `1.68 mm` splitter at `v2_split_ratio = 0.47` (`47%` Front / `53%` Rear) |
| **Stage 2** | Twin Swept Parallel-`YZ` Arms | Front `X: 33.0 → 9.5`<br>Rear `X: 41.0 → 9.5`<br>`Z_outer: 3.02..15.18` | Front: `91.7 → 83.9`<br>Rear: `104.3 → 83.9`<br>(`167.8` combined) | Rounded rectangles (`R_in = 2.0`, `R_out = 3.68`); max overhang `34.7°` Front / `40.7°` Rear; clears bare heater block by **`4.92 mm`** (`|Y| ≥ 14.92`) and wire bundle by `> 1.5 mm` |
| **Stage 3A** | Tapered Volute Headers + `45°` Nose Caps | `X: +9.5 → -9.0` (header)<br>`X: -9.0 → -11.5` (cap) | `83.9 → 24.3` per side | 2-section linear ruled lofts (zero spline overshoot!); outer `±Y` wall tapers at `15.7°` to hold uniform static pressure across the `18 mm` slot; `45°` nose cap clears GT2 belt (`X = -13.0`) |
| **Stage 3B** | Straight `26.5°` Converging Exit Throats | `X: -9.0..+9.0` inner<br>`|Y|: 21.86 → 15.60`, `Z: 9.65 → 6.30` | **`75.6 × 2 = 151.2`** (`38.6%`, `2.59 : 1`) | Analytic `YZ` extrusion along `X` (`0°` overhang on `+X` bed!); converges `4.8 → 4.2 mm` height; outer top tucked cleanly at `(±20.0, 11.03)` inside header (zero external fins!) |

---

## 3. Exit Tangent & Thermal Clearance Geometry

With exit mouth centers at `(0, ±15.60, 6.30 mm)` and downward pitch `θ = 26.5°` (`tan 26.5° = 0.4986`, `sin 26.5° = 0.4462`, `cos 26.5° = 0.8949`):

- **Centerline Impingement Point (`Y = 0`):** `Z = 6.30 - 15.60 × tan(26.5°) = -1.48 mm` (inside target `[-1.5, -1.0 mm]`).
- **Upper Inner Jet Boundary at Heater Block Edge (`|Y| = 10.0 mm`):** Starts at `(±16.54, 8.18)` → passes at **`Z = +4.92 mm < 5.00 mm`** (clears bottom of bare heater block).
- **Lowest Outer Lip (`Z_min`):** `6.30 - (2.10 + 1.68) × cos(26.5°) = +2.92 mm` (`≥ 2.80 mm` bed clearance).
- **Heater Block Gap on Exit Face at `Z = 5.0 mm`:** `|Y| = 14.95 mm` (**`4.95 mm ≥ 4.50 mm`** radial air gap).

---

## 4. SolidCraft Parametric Model Architecture

All V1 duct features (`273, 279, 284, 285, 286, 287, 298, 338, 339, 346, 349`) are suppressed in `Toolhead redesign.sc`, preserving `Top_Carriage_Mount`, `Blower_4020_Parametric`, `Fit_Check_Coupon`, and all 9 `Ghost_*` keep-outs intact.

### V2 Parameters
| Parameter | Value | Description |
|---|---|---|
| `v2_wall` | `1.68 mm` | `4 × 0.42 mm` perimeters (all walls & internal splitter septum) |
| `v2_collar_wall` | `1.80 mm` | 3-sided U-collar wall thickness (`+X = +57.55 mm` bed face) |
| `v2_collar_h` | `7.0 mm` | Slip-fit collar insertion depth (`Z = 18.0..25.0 mm`) |
| `v2_r_out` / `v2_r_in` | `13.3 mm` / `10.24 mm` | Elbow outer back and inner ceiling arc radii |
| `v2_split_ratio` | `0.47` | Parametric splitter bias (`47%` Front / `53%` Rear → `50.2/49.8` CFD split) |
| `v2_slot_w` / `v2_slot_h` | `18.0 mm` / `4.2 mm` | Exit nozzle slot dimensions (`151.2 mm²` combined exit area) |
| `v2_aim_deg` | `26.5 deg` | Downward exit jet pitch angle |

### SolidCraft Feature Order (No `solid.shell` on Lofts)
1. **Outer Solid Construction (`operation: "new"` / `"join"`):** `V2_ElbowOuter` (`XZ` symmetric `32.10 mm`) → `V2_BlowerUCollar` (`XY` U-profile `7.0 mm`) → `V2_FrontArmSweepOuter` + `V2_FrontHeaderOuter` + `V2_FrontCapOuter` → `V2_RearArmSweepOuter` + `V2_RearHeaderOuter` + `V2_RearCapOuter` → `V2_NozzleThroatsOuter` (`YZ` analytic extrusion).
2. **Matched Cavity Subtraction (`operation: "cut"`):** `V2_ElbowCavityCut` (`XZ` symmetric `24.80 mm`, stopping at `X = 32.60 mm` to preserve the front wall between arms) → `V2_FrontArmSweepCut` + `V2_FrontHeaderCut` + `V2_FrontCapCut` → `V2_RearArmSweepCut` + `V2_RearHeaderCut` + `V2_RearCapCut` → `V2_NozzleThroatsCut` (`YZ` extrusion extending `+2.5 mm` past exit lip for clean Boolean cut).
3. **Internal & Mechanical Features:** `V2_SplitterSeptum` (`XZ` symmetric `1.68 mm` at `Y = -16.4 + v2_split_ratio * 24.8`) → `V2_Duct3rdEarTab` (`YZ` at `X = 55.75..57.55` with `Ø3.5 mm` lock hole) → `V2_ScrollReliefCut` (`R = 20.35 mm` cylinder cut on `X = 35.8..55.75` clearing blower scroll) → `body.print_face` on `+X = +57.55 mm` → `V2_TangentVerifySketch` (visual construction rays).
