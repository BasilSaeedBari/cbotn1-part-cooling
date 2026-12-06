# 04 — Project Management Plan, Revision Log & Build Guide (PMP)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System  
**Document ID:** `CBOTN1-PMP-003` | **Revision:** `3.2` | **Date:** `2026-12-07`

---

## 1. Engineering Revision History

| Revision | Milestone | Key Changes & Outcomes |
|---|---|---|
| **V1.0** | Initial Dual-Opposed Duct | Built `Top_Carriage_Mount` (FEM: `0.106 MPa`, `1,044 Hz`), `Blower_4020_Parametric`, and `Cooling_Duct` V1. Identified 90° plenum slam, misaligned tangents, and self-intersecting NURBS. |
| **V2.0** | Zero-Twist 4-Stage Duct + 3-Sided U-Collar | Replaced twisted V1 lofts with single-plane geometry (`XZ` elbow + parallel-`YZ` arms + tapered headers + `26.5°` throats), added `R20.35 mm` scroll relief & `Duct3rdEarTab`. Verified `Q = 548k mm³/s`, `50.2/49.8%` split, `0` clips, `6.2g` FEM (`0.048 MPa`, `965 Hz`), but `-27°` `-X` skew limited approach speed (`2.86 m/s`). |
| **V2.1** | Curved Closer Fangs + Internal Turning Vanes | Pulled mouths inward (`|Y| = 15.0 mm`) and added 2 curved `1.05 mm` vanes per side. Cut skew `-92%` (`-2.2°`) and boosted approach speed `+44%` (`4.11 m/s`), **but** vane drag choked 4020 flow by `-35%` (`358k mm³/s`), vane tips protruded, and arms looked chunky (`11.2 mm` tall). |
| **V3.0 / V3.1** | Smooth Slim Constant-Area Swept Pipes | Eliminated dead-end headers, sharp `90°` side chutes, and all vanes. Built twin `G1`-tangent swept pipes (`15.0 × 8.60 mm`, `D_h = 8.23 mm`) turning smoothly `90°` at `(0, 0)` with roof-ramp exit tips. Boosted flow **`+46.3%` (`523k mm³/s`)** and approach speed **`+45%` (`5.96 m/s`)** over V2.1, **but** the `23.4°` roof-only ramp allowed upper plumes to graze the bare heater block (`Z = 5..15 mm`). |
| **V3.2 (Current Release)** | **`≤ 11°` Laminar Convergence + `0° → 14° → 28°` Curved Downward Exit Bend** | Applied both formal aerodynamic insights: (1) kept width constant (`13.8 mm`, `0°` flare) and lowered pipe height to **`7.50 mm`** (**-33% slimmer than V2.1!**) so vertical convergence (`4.90 → 4.00 mm` over `5.5 mm`) strictly obeys **`9.35° < 11.0°` (`2.6×` rule)**; (2) replaced the roof-only ramp with a **multi-segment `0° → 14° → 28°` downward bend** turning both roof and floor together while keeping the outer base flat on `Z = 2.95 mm`. **Eliminated bare heater-block spill (`0.06–0.37 m/s` ambient calm), boosted nozzle-tip impingement pressure `+146%` (`14.52 vs. 5.90 Pa`), hit `11.89 m/s` peak jet speed, and cut 6.2g FEM peak stress in half (`0.100 MPa`, SF `450×`, `495.1 Hz`).** |

---

## 2. Risk Register & Mitigations

| Risk ID | Risk Description | Likelihood / Impact | Mitigation Implemented / Planned |
|---|---|---|---|
| `RSK-01` | **Thermal softening of PETG or PID overshoot near bare heater block** (`~240 °C`) | Low / High | **Resolved in V3.2:** `28°` curved downward exit directs top jet ray at `Z = 4.54 < 5.00 mm` (zero heater-block cooling: `0.06–0.37 m/s`); `3.89 mm` lip gap cooled continuously by `11.9 m/s` internal airflow; print in PETG (minimum) or ABS/ASA for `> 245 °C`. |
| `RSK-02` | **Air leakage at open `-X` face of 3-sided U-collar** | Low / Medium | U-collar legs sit `0.20 mm` from `Top_Carriage_Mount` (`X = 35.8`) and clamp tightly via the 3rd-ear M3 lock bolt; optionally apply a `0.5 mm` Kapton/foam strip on the mount face. |
| `RSK-03` | **Internal ceiling bridge quality on curved `Z = 9.05 mm` pipe roof** | Low / Medium | `45°` upper internal bevels keep the flat internal roof span compact (`10.4 mm` straight-line equivalent across short curved chords); use `30–50%` bridge fan speed and `0.16 mm` layers in PETG. |
| `RSK-04` | **Internal FDM stair-stepping degrading laminar boundary layer** | Low / Medium | Slice at **`0.16 mm` layer height**, glossy PETG/ABS/ASA, calibrated flow rate, 4 perimeters, zero supports. |

---

## 3. Bill of Materials (BOM)

| Qty | Item | Specification / Source |
|---|---|---|
| `1` | `Cooling_Duct_V3_2` | 3D-printed PETG/ABS/ASA (`14.0 g`) — [Cooling_Duct_V3_2.stl](../exports/Cooling_Duct_V3_2.stl) |
| `1` | `Top_Carriage_Mount` | 3D-printed PETG/ABS/ASA (`11.4 g`) — [Top_Carriage_Mount.stl](../exports/Top_Carriage_Mount.stl) |
| `1` | 4020 Radial Blower Fan | 24 V DC, `40 × 40 × 20 mm`, `28 × 19 mm` outlet, 3 mounting ears (e.g., GDSTime Dual Ball) |
| `2` | M3×10 mm SHCS | Carriage top mounting slots (`10 mm` pitch) |
| `2` | M3×25 mm SHCS + M3 Hex Nut | Upper 4020 blower ears (`34 mm` pitch, captive nut tracks in mount) |
| `1` | M3×28 mm SHCS + M3 Hex Nut *(or zip-tie)* | 3-part lock through `V32_Duct3rdEarTab` → Blower 3rd ear → `Top_Carriage_Mount` lower slot |

---

## 4. Recommended Slicer & Print Settings (V3.2 Upright)

| Setting | Recommended Value | Rationale |
|---|---|---|
| **Export File** | `exports/Cooling_Duct_V3_2.stl` or `exports/CBotN1_All_Printable_Parts_V3_2.3mf` | Already laid flat upright on `Z = 2.95 mm` print bed face |
| **Material** | Glossy PETG (or ABS/ASA for >245 °C hotend) | Smooth internal pipe finish + thermal safety |
| **Nozzle / Layer Height** | `0.40 mm` nozzle / **`0.16 mm` layers** (`0.20 mm` OK) | Keeps `0°→14°→28°` curved exit channels smooth |
| **Perimeters / Walls** | **4 perimeters** (`0.40 mm` width) | Airtight solid `1.20–1.40 mm` pipe walls + `1.81 mm` elbow heel |
| **Infill** | 20% Gyroid | Lightweight stiffness in elbow & collar |
| **Supports / Brim** | **Supports: OFF** \| Brim: Optional (`3 mm` outer skirt) | Entire bottom base sits flat on `Z = 2.95 mm`; `45°` elbow heel, `45°` 3rd-ear gusset & `45°` chamfers |
| **Cooling (while printing PETG)** | 30%–50% fan on bridges & `28°` exit bend | Keeps internal ceiling and nozzle exit lip crisp |
