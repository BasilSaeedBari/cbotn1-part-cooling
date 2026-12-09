# 04 — Project Management Plan, Revision Log & Build Guide (PMP)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System  
**Document ID:** `CBOTN1-PMP-006` | **Revision:** `6.2` | **Date:** `2026-12-08`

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
| **V6.2 (Current Verified Release)** | **Zero-Support + Strictly `≤ 11°` Per-Segment Convergence (`-9.5°` 4020) + `2.80 CFM` & `240 °C` Brass/Al CHT** | Repositioned blower to `-9.5°` (`O = [60, 0, 5]`, `Z_max = 34.37 ≤ 36.50 mm` — `2.13 mm` `KO-10c` margin), lengthened duct run (`62.3+ mm`) so **every segment (`S0→S7`) converges at `9.73°–10.45° ≤ 11.0°`** with **`0°` outward flare** and **`0.00 mm²` external overhangs** across all 3 printable parts. Verified in **two-stage FieldCraft CFD + `0.25 mm` CHT**: **`379.8k mm³/s` (`0.805 CFM`) @ `72.0 Pa`** under `≤ 2.80 CFM` cap, **`49.92% / 50.08%`** split, **`12.38 m/s`** peak speed, duct tips **`20–25 °C`**, melt pool **`31.4 °C`**, bare-block + brass nozzle heat loss **`23.40 W` (`58.5%` of 40 W)**. Documented honest trade-offs: `~4–5 mm` `-X` jet skew, `4.2 m/s` lower-block corner grazing (silicone sock advised), and `+5 mm`/side `Y` overhang of outside blower below `Z = 34.4 mm`. |

---

## 2. Risk Register & Mitigations

| Risk ID | Risk Description | Likelihood / Impact | Mitigation Implemented / Planned |
|---|---|---|---|
| `RSK-01` | **Bare heater-block convective loss (`20.3 W`) at `240 °C` PETG** | Medium / Medium | **V6.2 CHT Verified:** Total bare-block + brass-nozzle loss is **`23.40 W` (`58.5%` of a `40 W` heater cartridge)** — `16.6 W` headroom with zero thermal runaway risk, and printed duct tips stay cool at **`20–25 °C`**. **Action:** Install a **silicone heater-block sock** to cut the `20.3 W` bare-block loss by ~60–75% (`< 10 W` total load). |
| `RSK-02` | **Air leakage at collar pocket / blower nozzle sleeve (`Z = 21.3–24.1 mm`)** | Medium / Low | Stage 1 CFD showed `~224k mm³/s` recirculation across the un-shrouded upper collar step when `Blower_4020` was omitted. Seat the real 4020 outlet snugly into the collar pocket, lock with the 3rd-ear M3 bolt, and optionally add a thin `0.5 mm` Kapton/foam gasket strip to recover extra flow toward `~1.0+ CFM`. |
| `RSK-03` | **`~4–5 mm` `-X` forward skew of colliding twin jets** | Low / Low | V6.2's swept arms carry `-4.0..-4.5 m/s` `-X` momentum alongside `±6.7–7.3 m/s` `Y` momentum, centering the colliding peak `~4–5 mm` toward `-X` of `(0, 0)` (nozzle still gets `3.1–3.9 m/s` approach & `31.4 °C` melt-pool air). Candidate for a future **V6.3** `+2–3 mm` `+X` exit shift. |
| `RSK-04` | **Outside blower `Y` width (`Y ∈ [-16.75, +24.75]`) at `X = 56..100, Z ≤ 34.4 mm`** | Low / Medium | Carriage bracket stays strictly within `KO-11` (`Y ∈ [-10.6, +18.6]`), while the `40 mm` blower extends `+5 mm`/side past carriage `Y` walls out at `X = 56..100 mm` (below `KO-10c` `Z = 36.5 mm`). **Verify physical endstop-switch clearance during dry fit.** |
| `RSK-05` | **Internal `45°` gable crown bridge (`3.1–4.1 mm`) & FDM stair-stepping** | Low / Low | Print flat on tagged `Z = 2.95 mm` base (`supports OFF`) at **`0.16 mm` layers**, 4 perimeters, 30–50% bridge cooling in glossy PETG/ABS/ASA. |
| `RSK-06` | **V6.2 Structural/Modal FEM not yet executed** | Low / Low | Two-piece bolted lap joint (`2×` M3) + `3.7 mm` deck + `13.56 g` flat-base duct are structurally conservative (comparable to V3.2's SF `450×` / `495 Hz`); run `tet10` FEM before high-accel (>6g) printing if desired. |

---

## 3. Bill of Materials (BOM — V6.2 Zero-Support 3-Part Assembly)

| Qty | Item | Specification / Source |
|---|---|---|
| `1` | `Cooling_Duct_V6_2` | 3D-printed PETG/ABS/ASA (**`13.56 g`**) — [Cooling_Duct_V6_2.stl](../exports/v6_2/Cooling_Duct_V6_2.stl) |
| `1` | `Mount_CarriageBracket_V6_2` | 3D-printed PETG/ABS/ASA (**`6.36 g`**) — [Mount_CarriageBracket_V6_2.stl](../exports/v6_2/Mount_CarriageBracket_V6_2.stl) |
| `1` | `Mount_BlowerDeck_V6_2` | 3D-printed PETG/ABS/ASA (**`11.10 g`**) — [Mount_BlowerDeck_V6_2.stl](../exports/v6_2/Mount_BlowerDeck_V6_2.stl) |
| `1` | 4020 Radial Blower Fan | 24 V DC, `40 × 40 × 20 mm`, `≤ 2.80 CFM`, `28 × 19 mm` outlet, 3 mounting ears |
| `1` | Silicone Heater-Block Sock *(Recommended)* | Standard `20 × 20 × 10 mm` block sock (eliminates most of the `20.3 W` bare-block loss) |
| `2` | M3×10 mm SHCS | Carriage top mounting holes (`Mount_CarriageBracket_V6_2` → `Ghost_Carriage`) |
| `2` | M3×10 mm SHCS + M3 Hex Nut | 2-piece mount lap joint (`Mount_CarriageBracket_V6_2` ↔ `Mount_BlowerDeck_V6_2`) |
| `3` | M3×25 mm SHCS + M3 Hex Nut | 4020 blower mounting ears into `3×` flush top hex nut pockets on `Mount_BlowerDeck_V6_2` *(lower ear also locks `Cooling_Duct_V6_2` 3rd-ear tab)* |

---

## 4. Recommended Slicer & Print Settings (V6.2 — 100% Zero Supports)

| Setting | Recommended Value | Rationale |
|---|---|---|
| **Export File** | [`exports/v6_2/CBotN1_All_Printable_Parts_V6_2.3mf`](../exports/v6_2/CBotN1_All_Printable_Parts_V6_2.3mf) *(or individual `.stl`s)* | All 3 parts are **pre-oriented flat on their tagged `body.print_face`** (`0.00 mm²` external overhangs) |
| **Material** | Glossy PETG (or ABS/ASA for >245 °C hotend) | CHT proves duct tips stay `20–25 °C` (`50+ °C` margin below PETG HDT) |
| **Nozzle / Layer Height** | `0.40 mm` nozzle / **`0.16 mm` layers** (`0.20 mm` OK) | Keeps `≤ 11°` internal ramps and `29.5°/23.0°` exit channels laminar |
| **Perimeters / Walls** | **4 perimeters** (`0.42 mm` width) | Airtight solid duct walls and rigid M3 bolt bosses |
| **Infill** | 20–25% Gyroid | Lightweight stiffness in duct collar and 2-piece mount lap joint |
| **Supports / Brim** | **Supports: OFF (Mandatory Verified)** \| Brim: Optional (`3 mm` outer skirt) | Dead-flat `Z = 2.95 mm` duct base + `45°` internal gable (`3.1–4.1 mm` crown bridge) + flat-laid mount plates |
| **Cooling (while printing PETG)** | 30%–50% fan on internal gable crown bridge | Keeps the narrow `3.1–4.1 mm` internal arch clean without sagging |
