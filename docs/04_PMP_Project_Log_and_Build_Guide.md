# 04 — Project Management Plan, Revision Log & Build Guide (PMP)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System  
**Document ID:** `CBOTN1-PMP-006` | **Revision:** `6.5` | **Date:** `2026-12-09`

---

## 1. Engineering Revision History

| Revision | Milestone | Key Changes & Outcomes |
|---|---|---|
| **V1.0** | Initial Dual-Opposed Duct | Built `Top_Carriage_Mount` (FEM: `0.106 MPa`, `1,044 Hz`), `Blower_4020_Parametric`, and `Cooling_Duct` V1. Identified 90° plenum slam, misaligned tangents, and self-intersecting NURBS. |
| **V2.0** | Zero-Twist 4-Stage Duct + 3-Sided U-Collar | Replaced twisted V1 lofts with single-plane geometry (`XZ` elbow + parallel-`YZ` arms + tapered headers + `26.5°` throats), added `R20.35 mm` scroll relief & `Duct3rdEarTab`. Verified `Q = 548k mm³/s`, `50.2/49.8%` split, `0` clips, `6.2g` FEM (`0.048 MPa`, `965 Hz`), but `-27°` `-X` skew limited approach speed (`2.86 m/s`). |
| **V2.1** | Curved Closer Fangs + Internal Turning Vanes | Pulled mouths inward (`|Y| = 15.0 mm`) and added 2 curved `1.05 mm` vanes per side. Cut skew `-92%` (`-2.2°`) and boosted approach speed `+44%` (`4.11 m/s`), **but** vane drag choked 4020 flow by `-35%` (`358k mm³/s`), vane tips protruded, and arms looked chunky (`11.2 mm` tall). |
| **V3.0 / V3.1** | Smooth Slim Constant-Area Swept Pipes | Eliminated dead-end headers, sharp `90°` side chutes, and all vanes. Built twin `G1`-tangent swept pipes (`15.0 × 8.60 mm`, `D_h = 8.23 mm`) turning smoothly `90°` at `(0, 0)` with roof-ramp exit tips. Boosted flow **`+46.3%` (`523k mm³/s`)** and approach speed **`+45%` (`5.96 m/s`)** over V2.1, **but** the `23.4°` roof-only ramp allowed upper plumes to graze the bare heater block (`Z = 5..15 mm`). |
| **V3.2 (Legacy Verified Baseline)** | **`≤ 11°` Tip Convergence + `0° → 14° → 28°` Curved Bend** | Vertical 4020 (`Z = 63.5 mm`), `7.50 mm` slim pipes, `9.35°` exit convergence, `0.06–0.37 m/s` heater-block side calm, `14.52 Pa` nozzle stagnation (legacy `3.67 CFM` isothermal), `6.2g` FEM SF `450×`, `495.1 Hz`. *Later superseded by newly measured `KO-10a/b/c` stepped gantry ceiling (`Z ≤ 36.5 mm` past `X = 43.4 mm`).* |
| **V4** *(Suppressed CAD)* | Raised Vertical 4020 (`+12 mm`) | Tested raising the vertical 4020 to soften the 90° bend; immediately invalidated by the `KO-10` top ceiling (`Z ≤ 50`) and `KO-11` switch corridor (`Y ∈ [-11, +19]`). |
| **V5** *(Pre-CFD Export)* | Sideways `90°`-Rotated 4020 (`-X` Outlet) | Eliminated 90° plenum slam and passed `KO-11`, `0` clashes, and `ECO-01` (`2.50 mm` uniform M3 boss wall), **but** failed the newly measured `KO-10c` far-side ceiling (`Z = 49.5 > 36.5 mm` for `X > 43.4 mm`). |
| **V6-A & V6-B** *(Drafts)* | `KO-10a/b/c` & `KO-12` Outside 4020 Candidates | Modeled `Ghost_PneumaticFitting` (`KO-12`, `Ø12 mm` rising `13 mm` above carriage) and created two `Z ≤ 36.5 mm` outside concepts: **V6-A** (`-12°` nose-down) and **V6-B** (`0°` horizontal). User leaned into V6-A, but DfAM audit exposed `356–2,226 mm²` support overhangs. |
| **V6.1** *(Pre-CFD Export)* | Zero-Support DfAM V6-A | Split the mount into a 2-piece flat-printing bolted bracket + deck and locked the duct onto a dead-flat `Z = 2.95 mm` base with `45°` gabled roof (`0.00 mm²` external overhangs). **However**, audit caught `12.6°–20.1°` height drops and a `14.9°` lateral flare violating `REQ-AERO-06` (`≤ 11°`). |
| **V6.2 (Verified Release)** | **Zero-Support + Strictly `≤ 11°` Per-Segment Convergence (`-9.5°` 4020)** | First `KO-10a/b/c` & `KO-12` zero-support + `≤ 11°` duct (`78.1 mm²` exits). Verified at `379.8k mm³/s`, `12.38 m/s`, `23.40 W` bare loss, **but** short `2.35 mm` exit turn caused `4.2 m/s` bare-block corner grazing and `~4–5 mm` `-X` skew. |
| **V6.3** *(CFD/CHT Verified — Superseded by V6.5)* | **Thinned `41.9 mm²` Nozzle-Perspective Ray Exits (`0°→12.5°→25.9°`, `X = 0`) + Hybrid Offset/Curved Scoop Splitter + Asymmetric `65/35` Blower CFD** | Cut exit area `-46%` to **`41.9 mm²`**, built full `7.0 mm` curved downward throats aligned strictly along `±Y` at `X = 0` (`29.5°/32.1°` actual jet aim), and added a curved airfoil scoop splitter (`38/62%` bore). **Massive gains:** **`+148%` nozzle approach speed (`9.53/7.67 m/s`)**, **`+174%` nozzle stagnation (`+12.18 Pa`)**, **`+127%` melt-pool pressure (`+14.98 Pa`)**, **`-90%` heater-block corner pressure**, **`-24%` bare hotend heat loss (`17.79 W`)**, and **zero `-X` skew**. **Caught `~0.35–0.45 mm` Front inner-wall pinch (`~95k mm³/s` leak)** in `v63_cfd_section_z8_wire.png`. |
| **V6.4** *(Pre-CFD Archive)* | **Sealed `1.50 mm` V-Crotch Walls + `-1.45 mm` Scoop Shift + Tighter `R = 7.0 mm` U-Turn + 8-Pt Rounded Slot** | Matched 11-section inner/outer control planes (`0` wall pinch), slimmed U-turn radius, added 8-pt rounded slot & flush `15.70 mm` collar. Superseded before CFD by V6.5's printable `R = 0.85 mm` bullnose crotch and `4.20 mm` `KO-02` clearance. |
| **V6.5 (Active CFD/CHT Verified Release)** | **Blunt `R = 0.85 mm` (`Ø1.70 mm` 4-Perimeter) Bullnose Crotch + Sealed Walls + `R = 6.8 mm` U-Turns + `H_perp = 2.55 mm` (`34.3 mm²`) `26.5°` Rounded Exits** | **Two-stage zero-compromise GPU CFD & `0.25 mm` `240 °C` Brass/Al CHT verified:** **ZERO V-crotch wall leak** (`RSK-07` CLOSED: `154.8k` mid-arm → `157.6k mm³/s` exit, `0.334 CFM`), **lowest bare hotend heat loss ever (`14.29 W` = `35.7%` of 40 W, `-19.7%` vs V6.3, `-38.9%` vs V6.2)**, **pure ambient `19.66 °C` melt-pool air**, **dead-calm heater-block sides (`0.30–0.52 m/s`)**, **exact `X = 0` bilateral symmetry (`-1.46 / +1.48 m/s`)**, and **room-temp PETG tips (`17.4–20.6 °C`)**. *Honest trade-off:* ultra-thin `34.3 mm²` exits raised plenum backpressure (`~113 Pa`), trimming flow (`158k` vs V6.3's `250k`) and leaving split at `55.25/44.75%` (recoverable in a future V6.6 by opening `H_perp` to `3.0–3.2 mm`). |

---

## 2. Risk Register & Mitigations

| Risk ID | Risk Description | Likelihood / Impact | Mitigation Implemented / Planned |
|---|---|---|---|
| `RSK-01` | **Bare heater-block convective loss at `240 °C` PETG** | **Low / Low (Mitigated in V6.5)** | **V6.5 CHT Verified:** Bare hotend loss dropped to **`14.29 W` (`35.7%` of a `40 W` heater cartridge — `25.7 W` headroom!)**, down `-38.9%` from V6.2's `23.40 W` and `-19.7%` from V6.3's `17.79 W`. Printed duct tips stay **`17.4–20.6 °C`**. Silicone sock still recommended as good practice (`< 6 W` total load). |
| `RSK-02` | **Air leakage at collar pocket / blower nozzle sleeve (`Z = 21.3–24.1 mm`)** | Low / Low | V6.5 tightened collar clearance to `+0.15 mm`/side (`28.3 × 19.3 mm`) and matched `S0` roof flush (`15.70 mm`). Seat the real 4020 outlet snugly and lock with the 3rd-ear M3 bolt. |
| `RSK-03` | **`~4–5 mm` `-X` forward skew of colliding twin jets** | **CLOSED (V6.3 / V6.5)** | Resolved by `7.0 mm` straight `±Y`-aligned throats at `X = 0.00 mm`. V6.5 Stage 1 confirms exact `X = 0` bilateral splash (`vx = -1.46 / +1.48 m/s` at `X = ±2 mm`, `vx = -0.12 / -0.07 m/s` at exits). |
| `RSK-04` | **Outside blower `Y` width (`Y ∈ [-16.75, +24.75]`) at `X = 56..100, Z ≤ 34.4 mm`** | Low / Medium | Carriage bracket stays strictly within `KO-11` (`Y ∈ [-10.6, +18.6]`), while the `40 mm` blower extends `+5 mm`/side past carriage `Y` walls out at `X = 56..100 mm` (below `KO-10c` `Z = 36.5 mm`). **Verify physical endstop-switch clearance during dry fit.** |
| `RSK-05` | **Internal `45°` gable crown bridge (`4.50 mm`) & FDM stair-stepping** | Low / Low | Print flat on tagged `Z = 2.95 mm` base (`supports OFF`) at **`0.16 mm` layers**, 4 perimeters, 30–50% bridge cooling in glossy PETG/ABS/ASA. |
| `RSK-06` | **V6.5 Structural/Modal FEM not yet executed** | Low / Low | Two-piece bolted lap joint (`2×` M3) + `3.7 mm` deck + flat-base duct (`16.67 g`) are structurally conservative; run `tet10` FEM if validating for `> 6g` CoreXY accelerations. |
| `RSK-07` | **V6.3 Front inner-wall pinch (`~0.35–0.45 mm` at `X = 50–56 mm`)** | **CLOSED (Verified in V6.5)** | Resolved in V6.5 with matched 11-section `1.50 mm` uniform walls + `R = 0.85 mm` (`Ø1.70 mm` 4-perimeter) bullnose crotch. **ZERO leak** confirmed in `v65_cfd_section_z8_wire.png` and discrete flow conservation (`154.8k` mid-arm → `157.6k mm³/s` exit). |
| `RSK-08` | **V6.5 ultra-thin `34.3 mm²` exit backpressure (`0.334 CFM`, `55.25/44.75%` split)** | Low / Low | Thinning `H_perp` to `2.55 mm` raised plenum static pressure to `~113 Pa` (above the `78 Pa` slow-tongue stall), trading peak volumetric flow (`158k` vs V6.3's `250k`) for superior thermal isolation (`14.29 W`, `19.66 °C` melt pool). If higher bridging airflow is needed on steep overhangs, open `H_perp` to `3.0–3.2 mm` (`~42–46 mm²`) in a future **V6.6**. |

---

## 3. Bill of Materials (BOM — V6.5 Zero-Support 3-Part Assembly)

| Qty | Item | Specification / Source |
|---|---|---|
| `1` | `Cooling_Duct_V6_5` | 3D-printed PETG/ABS/ASA (**`16.67 g`**, sealed `1.50 mm` walls + `R = 0.85 mm` bullnose) — [Cooling_Duct_V6_5.stl](../exports/v6_5/Cooling_Duct_V6_5.stl) |
| `1` | `Mount_CarriageBracket_V6_2` | 3D-printed PETG/ABS/ASA (**`6.36 g`**) — [Mount_CarriageBracket_V6_2.stl](../exports/v6_5/Mount_CarriageBracket_V6_2.stl) |
| `1` | `Mount_BlowerDeck_V6_2` | 3D-printed PETG/ABS/ASA (**`11.10 g`**) — [Mount_BlowerDeck_V6_2.stl](../exports/v6_5/Mount_BlowerDeck_V6_2.stl) |
| `1` | 4020 Radial Blower Fan | 24 V DC, `40 × 40 × 20 mm`, `≤ 2.80 CFM`, `28 × 19 mm` outlet, 3 mounting ears |
| `1` | Silicone Heater-Block Sock *(Optional / Recommended)* | Standard `20 × 20 × 10 mm` block sock (V6.5 already holds bare loss to `14.29 W = 35.7%` of 40 W) |
| `2` | M3×10 mm SHCS | Carriage top mounting holes (`Mount_CarriageBracket_V6_2` → `Ghost_Carriage`) |
| `2` | M3×10 mm SHCS + M3 Hex Nut | 2-piece mount lap joint (`Mount_CarriageBracket_V6_2` ↔ `Mount_BlowerDeck_V6_2`) |
| `3` | M3×25 mm SHCS + M3 Hex Nut | 4020 blower ears into `3×` flush top hex nut pockets on `Mount_BlowerDeck_V6_2` *(lower ear also locks `Cooling_Duct_V6_5` 3rd-ear tab)* |

---

## 4. Recommended Slicer & Print Settings (V6.5 — 100% Zero Supports)

| Setting | Recommended Value | Rationale |
|---|---|---|
| **Export File** | [`exports/v6_5/CBotN1_All_Printable_Parts_V6_5.3mf`](../exports/v6_5/CBotN1_All_Printable_Parts_V6_5.3mf) *(or individual `.stl`s)* | All 3 parts are **pre-oriented flat on their tagged `body.print_face`** (`0.00 mm²` external overhangs) |
| **Material** | Glossy PETG (or ABS/ASA for >245 °C hotend) | V6.5 CHT proves duct tips stay **`17.4–20.6 °C`** (`50+ °C` margin below PETG HDT) |
| **Nozzle / Layer Height** | `0.40 mm` nozzle / **`0.16 mm` layers** (`0.20 mm` OK) | Keeps `≤ 10.7°` internal ramps, `R = 0.85 mm` bullnose, and `26.5°` rounded throats crisp |
| **Perimeters / Walls** | **4 perimeters** (`0.42 mm` width) | Fully solid `1.50 mm` walls & `Ø1.70 mm` bullnose crotch (`0` pinholes!) |
| **Infill** | 20–25% Gyroid | Lightweight stiffness in duct collar and 2-piece mount lap joint |
| **Supports / Brim** | **Supports: OFF (Mandatory Verified)** \| Brim: Optional (`3 mm` outer skirt) | Dead-flat `Z = 2.95 mm` duct base + `45°` internal gable (`4.50 mm` crown bridge) + flat-laid mount plates |
| **Cooling (while printing PETG)** | 30%–50% fan on internal gable crown bridge | Keeps the narrow `4.50 mm` internal arch clean without sagging |
