# 02 — System Design Document (SDD)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System (`Cooling_Duct_V3`)  
**Document ID:** `CBOTN1-SDD-003` | **Revision:** `3.0 (Smooth Constant-Area Swept Pipes)`  
**Master CAD File:** [Toolhead redesign.sc](../Toolhead%20redesign.sc)

---

## 1. Aerodynamic Evolution: Why V3 Outperforms V2.0 and V2.1

A low-static-pressure **4020 24 V radial blower** (`115 Pa` stall, `391.8 mm²` outlet bore) is highly sensitive to internal pressure drop (`ΔP ∝ L / D_h⁵` and minor bend/vane losses `K·½ρV²`):

- **V2.0 Diagnosis (Unvaned Side-Chutes):** Delivered strong volumetric flow (`548k mm³/s`), but dead-end headers + abrupt `90°` side chutes introduced `-27°` `-X` cross-flow skew (`-4.77 m/s`), letting much of the jet miss the nozzle (`2.86 m/s` at `±8 mm`).
- **V2.1 Diagnosis (Turning Vanes Added):** Adding two curved `1.05 mm` internal vanes per side eliminated skew (`-2.2°`) and boosted approach velocity to `4.11 m/s`, **but** vane drag + tight manifold transitions choked 4020 volumetric flow by **-35%** (`358k mm³/s`) and left protruding vane tips + chunky `11.2 mm` vertical arm profiles.
- **V3 Breakthrough (Smooth Constant-Area Swept Pipes):** Eliminates dead-end manifolds, sharp `90°` side-chutes, and protruding vanes completely:
  1. **Large Hydraulic Diameter, Slim Profile:** Each swept pipe maintains a constant **`65.95 mm²`** (`131.9 mm²` combined) chamfered-oval cross-section (`W_in = 12.2 mm`, `H_in = 6.0 mm`, `D_h = 8.23 mm` vs. V2's `6.81 mm` slot) inside an outer height of just **`8.60 mm`** (**23% slimmer** than V2's `11.20 mm`).
  2. **`G1`-Tangent `XY` Circular Sweep:** Smooth 2-arc S-curves (`R_s = 14.66 mm` Front, `13.30 mm` Rear) transition tangentially into `90°` circular bends (`R_turn = 9.00 mm`) that point **dead-straight `±Y` at `(0, 0)`** — eliminating cross-flow skew naturally with **zero internal vanes**.
  3. **Wind-Tunnel Laminar Contraction Exit (`1.17 : 1`):** Over the final `4.2 mm` (`|Y| = 18.2 → 14.0 mm`), the pipe tapers downward along a smooth `28.2°` Coandă roof ramp (`Z_in: 10.15 → 7.90 mm`, `Z_out: 11.55 → 9.10 mm`) with gentle lateral transition (`W_in: 12.2 → 14.0 mm`, `A_exit = 56.6 mm²` per side = `113.2 mm²` combined). The mild `1.17 : 1` favorable pressure gradient (`dP/ds < 0`) suppresses inner-bend separation and accelerates twin focused jets cleanly beneath the bare heater block directly onto `(0, 0, -1.0 mm)`.

---

## 2. V3 4-Stage Geometry Breakdown & Area Progression

| Stage | Feature / Region | Coordinate Span (`mm`) | Internal Area (`mm²`) | Key Geometric & DfAM Properties |
|---|---|---|---|---|
| **Stage 0** | 3-Sided U-Collar + `V3_Duct3rdEarTab` | `X: 36.00..57.55`, `Y: -20.05..+12.05`, `Z: 18.0..25.0` | `391.8` (bore) | `+0.25 mm`/side slip-fit (`28.5 × 19.5` pocket), `R20.35 mm` scroll relief on `+Y`, open `-X` sealed against `Top_Carriage_Mount` (`X = 35.8`), `Ø3.5 mm` lock tab at `(55.75..57.55, +17.5, +21.5)` with **`45°` bottom gusset** (`0` supports upright!) |
| **Stage 1** | Smooth `XZ` Elbow + `45°` Heel + Splitter Septum | `X: 32.00..57.55`, `Y: -16.40..+8.40`, `Z: 2.95..18.00` | `391.8 → 141.4` net | Flat bed base `Z = 2.95 mm`; **`45°` outer heel** `(49.2, 2.95) → (57.55, 11.30)` (`1.81 mm` wall over `R_out = 10.35 mm` inner bend); inner roof fillet `R_in = 4.10 mm` matching `Z_in_top = 10.15 mm`; `1.20 mm` splitter septum tuned to `Y = -4.20 mm` (`50.5/49.5%` CFD split) |
| **Stage 2** | Constant-Area `G1`-Tangent Swept Pipes | `X: 38.5 → 0.0`, `|Y|: → 27.2 → 18.2`, `Z_out: 2.95..11.55` | **`65.95 × 2 = 131.9`** (`D_h = 8.23 mm`) | Outer `15.0 × 8.60 mm` (`1.20 mm` floor, `1.40 mm` walls/roof, `45°` lower & upper chamfers); `G1`-tangent 2-arc S-curves + `R_turn = 9.00 mm` `90°` circular bends; clears `Ghost_HeaterWires`, `Ghost_HeatsinkFan`, and `Ghost_Carriage` by `> 2.7–9.0 mm` |
| **Stage 3** | Smooth Converging Coandă Exit Tips | `|Y|: 18.20 → 14.00`, `X: -8.2..+8.2`, `Z_out: 2.95..9.10` | **`56.6 × 2 = 113.2`** (`1.17 : 1` tip, `3.46 : 1` overall) | 2-section ruled loft (`8` matched vertices, zero twist/spline overshoot); flat `Z = 2.95 mm` base; roof slopes `28.2°` down (`Z_in: 10.15 → 7.90 mm`), floor slopes `4.8°` down (`4.15 → 3.80 mm`); `6.15 mm` sleek tip height; `4.00 mm` air gap to bare heater block (`|Y| = 10.0`) |

---

## 3. Mathematical Path Definitions (`XY` Plane, `Z = 2.95 mm`)

Both sweep centerlines are strictly `G1`-tangent across every segment (zero kinks):

- **Front Path (`V3_FrontPath`):**
  1. Straight entry: `(38.50, -10.42) → (35.50, -10.42)`
  2. Tangent S-curve (`R_s = 14.6576 mm`, inflection `M = (22.25, -18.81)`): `(35.50, -10.42) → (9.00, -27.20)`
  3. `90°` circular bend (`R_turn = 9.00 mm`, center `(9.00, -18.20)`): `(9.00, -27.20) → (0.00, -18.20)`, exit tangent `(0, +1)`
- **Rear Path (`V3_RearPath`):**
  1. Straight entry: `(38.50, +2.82) → (35.50, +2.82)`
  2. Tangent S-curve (`R_s = 13.2961 mm`, inflection `M = (22.25, +15.01)`): `(35.50, +2.82) → (9.00, +27.20)`
  3. `90°` circular bend (`R_turn = 9.00 mm`, center `(9.00, +18.20)`): `(9.00, +27.20) → (0.00, +18.20)`, exit tangent `(0, -1)`

---

## 4. SolidCraft Parametric Feature Tree (`Cooling_Duct_V3`)

V1 and V2 features are preserved non-destructively (suppressed) inside `Toolhead redesign.sc`, keeping `Top_Carriage_Mount`, `Blower_4020_Parametric`, `Fit_Check_Coupon`, and all 9 `Ghost_*` keep-outs untouched.

1. **Outer Solid Construction (`new` / `join`):**
   - `V3_ElbowOuter` (`XZ` symmetric `32.10 mm`, flat `Z = 2.95 mm` base + `45°` heel)
   - `V3_BlowerUCollar` (`XY` U-profile `7.0 mm` at `Z = 18.0..25.0 mm`, open `-X` at `X = 36.0 mm`)
   - `V3_FrontPipeOuter` & `V3_RearPipeOuter` (`solid.sweep`, `orientation: "perpendicular"`, `15.0 × 8.60 mm` chamfered oval)
   - `V3_FrontTipOuter` & `V3_RearTipOuter` (`solid.loft`, `|Y| = 18.2 → 14.0 mm`, sleek `6.15 mm` exit height)
2. **Matched Cavity Subtraction (`cut`):**
   - `V3_ElbowCavityCut` (`XZ` symmetric `24.80 mm`, `R_out = 10.35 mm`, `R_in = 4.10 mm`, stops at `X = 33.80 mm`)
   - `V3_FrontPipeCut` & `V3_RearPipeCut` (`solid.sweep` along identical `V3_FrontPath` / `V3_RearPath`, `12.2 × 6.00 mm` inner oval)
   - `V3_FrontTipCut` & `V3_RearTipCut` (`solid.loft`, `|Y| = 18.25 → 13.00 mm` extrapolated past exit plane for clean razor-edge cut)
3. **Internal & Mechanical Features:**
   - `V3_SplitterSeptum` (`XZ` symmetric `1.20 mm` at `Y = -4.20 mm`, `Z = 4.15..17.50 mm`)
   - `V3_Duct3rdEarTab` (`YZ` at `X = 55.75..57.55`, `Ø3.5 mm` bolt bore at `(Y = +17.5, Z = +21.5)`, `45°` bottom gusset)
   - `V3_ScrollReliefCut` (`R = 20.35 mm` cylinder cut across `X = 35.80..55.75` clearing blower scroll)
   - `body.print_face` tagged on flat bottom `Z = 2.95 mm` (`F411:side:l1`), color `#ff6b35`.
