# 02 — System Design Document (SDD)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System (`Cooling_Duct_V3_2`)  
**Document ID:** `CBOTN1-SDD-003` | **Revision:** `3.2 (≤ 11° Laminar Convergence + 0°→14°→28° Curved Downward Nozzle Bend)`  
**Master CAD File:** [Toolhead redesign.sc](../Toolhead%20redesign.sc)

---

## 1. Aerodynamic Design Rules & Evolution (V2.0 → V2.1 → V3.1 → V3.2)

A low-static-pressure **4020 24 V radial blower** (`115 Pa` stall, `391.8 mm²` bore) demands smooth, low-loss internal aerodynamics governed by four core principles:

1. **Constant-Area `G1`-Tangent Swept Pipes (No Dead-End Headers, No Vanes):** Replacing V2.1's abrupt `90°` side chutes and protruding turning vanes with smooth circular `XY` sweeps (`R_turn = 9.2 mm`) naturally aligns the jets straight along `±Y` toward `(0, 0)` with zero vane drag.
2. **Laminar `≤ 11°` Included Convergence Rule (`2.6×` Run Rule, `REQ-AERO-06`):** To halve one duct dimension without inducing separation or excess pressure drop, the transition run must be **at least `2.6×` that starting dimension** (`≤ 11°` total included angle, `5.5°` per wall; `ΔH / run ≤ 2·tan(5.5°) = 0.1926`).
   - In **V3.1**, the vertical height contracted `6.00 → 4.10 mm` (`23.4°` included) over `4.2 mm` while flaring width laterally (`23.8°`).
   - In **V3.2**, the pipe width stays **100% constant (`13.8 mm`, `0.0°` lateral angle)** while vertical height contracts gently from **`4.90 → 4.00 mm`** (`ΔH = 0.90 mm`) over a `5.5 mm` bend centerline run — an exact **`9.35°` included angle (`< 11.0°`)**!
3. **Curved Multi-Segment Downward Angle Change (`0° → 14° → 28°`, `REQ-AERO-07`):** Ramping only the roof downward (as in V3.1) leaves the floor nearly horizontal (`4.8°`), allowing the upper jet boundary (`Z = 7.9 mm`) to clip the lower corner of the bare heater block (`Z = 5.0 mm`) and send wasted plumes upward. Turning **both** the roof and floor together through a smooth multi-segment downward bend (`0° → 14° → 28°`) lowers the exit top lip to `Z = 6.93 mm` (`|Y| = 14.5 mm`) and aims the entire jet parallel at `28°` downward — passing at **`Z = 4.54 mm < 5.00 mm`** at the bare heater block face (`|Y| = 10.0 mm`) with **zero heater-block spill**!

| Laminar `≤ 11°` Taper / `2.6×` Run Rule | Multi-Segment Curved Angle-Change Deflector | V3.2 Cutaway Implementation (`X = 0`) |
|---|---|---|
| ![11-Degree Convergence Rule](../images/reference/aero_rule_11deg_taper.jpg) | ![Curved Angle Change Deflector](../images/reference/aero_rule_curved_angle_change.png) | ![V3.2 CAD Cutaway X=0](../images/simulations/v32_cad_section_x0.png) |

---

## 2. V3.2 4-Stage Geometry Breakdown & Area Progression

| Stage | Feature / Region | Coordinate Span (`mm`) | Internal Area (`mm²`) | Key Geometric & DfAM Properties |
|---|---|---|---|---|
| **Stage 0** | 3-Sided U-Collar + `V32_Duct3rdEarTab` | `X: 36.00..57.55`, `Y: -20.05..+12.05`, `Z: 18.0..25.0` | `391.8` (bore) | `+0.25 mm`/side slip-fit (`28.5 × 19.5` pocket), `R20.35 mm` scroll relief on `+Y`, open `-X` sealed against `Top_Carriage_Mount` (`X = 35.8`), `Ø3.5 mm` lock tab at `(55.75..57.55, +17.5, +21.5)` with **`45°` bottom gusset** (`0` supports upright) |
| **Stage 1** | Smooth `XZ` Elbow + `45°` Heel + Splitter Septum | `X: 32.00..57.55`, `Y: -16.40..+8.40`, `Z: 2.95..18.00` | `391.8 → 121.5` net | Flat bed base `Z = 2.95 mm`; **`45°` outer heel** `(49.2, 2.95) → (57.55, 11.30)` (`1.81 mm` wall over `R_out = 10.35 mm` inner bend); inner roof fillet `R_in = 4.10 mm` matching `Z_in_top = 9.05 mm`; `1.20 mm` splitter septum at `Y = -3.70 mm` |
| **Stage 2** | Ultra-Slim Constant-Area `G1`-Tangent Swept Pipes | `X: 38.5 → 0.0`, `|Y|: → 28.7 → 19.5`, `Z_out: 2.95..10.45` | **`63.73 × 2 = 127.5`** (`D_h = 7.42 mm`) | Outer **`16.4 × 7.50 mm`** (**33% slimmer than V2.1!** `1.20 mm` floor, `1.30 mm` walls, `1.40 mm` roof, `45°` chamfers); `G1`-tangent 2-arc S-curves + `R_turn = 9.20 mm` `90°` bends; clears `Ghost_HeaterWires`, `Ghost_HeatsinkFan`, and `Ghost_Carriage` cleanly |
| **Stage 3** | `0° → 14° → 28°` Curved Downward Exit Bends | `|Y|: 19.50 → 14.50` (top) / `16.38` (bot), `Z_out_bot = 2.95` | **`54.14 × 2 = 108.3`** (`1.18 : 1` tip, **`9.35° < 11°`**) | Two ruled 2-section lofts (`0°→14°`, `14°→28°`, zero spline overshoot) on tilted normal planes; **constant `W_in = 13.8 mm` (`0°` lateral angle)**; `H_perp: 4.90 → 4.45 → 4.00 mm`; flat bottom stays locked on **`Z = 2.95 mm`** across all 3 stations (`0` floating overhangs!); top jet ray clears bare heater block at **`Z = 4.54 mm < 5.00 mm`** |

---

## 3. Mathematical Path & Tilted Exit Station Definitions

### 3.1 `G1`-Tangent `XY` Centerlines (`Z = 2.95 mm`)
- **Front Path (`V32_FrontPath`):** `(38.50, -10.42) → (35.50, -10.42)` → tangent S-curve (`R_s = 14.030 mm`, inflection `(22.35, -19.56)`) → `(9.20, -28.70)` → `90°` circular bend (`R_turn = 9.20 mm`, center `(9.20, -19.50)`) → `(0.00, -19.50)`, exit tangent `(0, +1)`.
- **Rear Path (`V32_RearPath`):** `(38.50, +2.82) → (35.50, +2.82)` → tangent S-curve (`R_s = 13.152 mm`, inflection `(22.35, +15.76)`) → `(9.20, +28.70)` → `90°` circular bend (`R_turn = 9.20 mm`, center `(9.20, +19.50)`) → `(0.00, +19.50)`, exit tangent `(0, -1)`.

### 3.2 Multi-Segment Downward Nozzle Planes (`0° → 14° → 28°`)
| Station | Tilt Angle `θ` | Inner Bottom `(0, ±Y, Z)` | Inner Top `(0, ±Y, Z)` | `H_perp` (`mm`) | Outer Bottom `Z` | Included Convergence |
|---|---|---|---|---|---|---|
| **Station 0** | `0°` | `(0, ±19.50, 4.15)` | `(0, ±19.50, 9.05)` | `4.90` | **`2.95 mm`** (flat bed) | — |
| **Station 1** | `14°` | `(0, ±17.90, 3.85)` | `(0, ±16.82, 8.17)` | `4.45` | **`2.95 mm`** (flat bed) | `9.3°` (`0°→14°`) |
| **Station 2 (Exit)** | `28°` | `(0, ±16.38, 3.40)` | `(0, ±14.50, 6.93)` | `4.00` | **`2.95 mm`** (flat bed) | `9.4°` (`14°→28°`) |

---

## 4. SolidCraft Feature Tree (`Cooling_Duct_V3_2`)

V1, V2, and V3.1 features remain non-destructively suppressed inside `Toolhead redesign.sc`, keeping `Top_Carriage_Mount`, `Blower_4020_Parametric`, `Fit_Check_Coupon`, and all 9 `Ghost_*` keep-outs intact.

1. **Outer Solid (`new` / `join`):** `V32_ElbowOuter` → `V32_BlowerUCollar` → `V32_FrontPipeOuter` + `V32_RearPipeOuter` (`solid.sweep`, `16.4 × 7.50 mm`) → `V32_FrontTipOutA/B` + `V32_RearTipOutA/B` (`0°→14°→28°` tilted-plane lofts).
2. **Inner Cavity Subtraction (`cut`):** `V32_ElbowCavityCut` → `V32_FrontPipeCut` + `V32_RearPipeCut` (`13.8 × 4.90 mm`) → `V32_FrontTipCutA/B/C` + `V32_RearTipCutA/B/C` (`C` extends `1.5 mm` past `28°` exit plane for razor-clean face cut).
3. **Internal & Mechanical Features:** `V32_SplitterSeptum` (`1.20 mm` at `Y = -3.70 mm`) → `V32_Duct3rdEarTab` (`45°` bottom gusset + `Ø3.5 mm` bolt bore) → `V32_ScrollReliefCut` (`R = 20.35 mm`) → `body.print_face` on flat bottom `Z = 2.95 mm`, color `#ff6b35`.
