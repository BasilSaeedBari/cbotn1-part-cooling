# 04 — Project Management Plan, Revision Log & Build Guide (PMP)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System  
**Document ID:** `CBOTN1-PMP-003` | **Revision:** `3.0` | **Date:** `2026-12-07`

---

## 1. Engineering Revision History

| Revision | Milestone | Key Changes & Outcomes |
|---|---|---|
| **V1.0** | Initial Dual-Opposed Duct | Built `Top_Carriage_Mount` (FEM-verified: `0.106 MPa`, `1,044 Hz`), `Blower_4020_Parametric` (calibrated against `images/reference/Fan_V2/`), and `Cooling_Duct` V1. Identified 3 blockers: 90° flat plenum slam, misaligned exit tangents, and self-intersecting NURBS triangles rejected by FieldCraft CFD. |
| **V2.0** | Zero-Twist 4-Stage Duct + 3-Sided U-Collar | Replaced twisted V1 lofts with single-plane geometry (`XZ` `R13.3/R14.0` elbow + parallel-`YZ` swept arms + tapered headers + `26.5°` throats), added `R20.35 mm` scroll relief & `Duct3rdEarTab`, removed stray external fins. Verified `Q = 548k mm³/s`, `50.2/49.8%` split, `0` interferences, and `6.2g` FEM (`0.0480 MPa`, `965 Hz`), but `-27°` `-X` skew limited approach speed (`2.86 m/s`). |
| **V2.1** | Curved Closer Fangs + Internal Turning Vanes | Pulled mouths inward to `|Y| = 15.0 mm` (`27.0°`) and added 2 curved `1.05 mm` internal vanes per side. Cut skew by `-92%` (`-2.2°`) and boosted approach speed `+44%` (`4.11 m/s`), **but** vane drag choked 4020 volumetric flow by `-35%` (`358k mm³/s`), vane upper corners protruded past the tilted mouth, and arms remained visually chunky (`11.2 mm` tall). |
| **V3.0 / V3.1 (Current Release)** | **Smooth Slim Constant-Area Swept Pipes** | Eliminated dead-end headers, sharp `90°` side chutes, and protruding vanes completely. Built twin `G1`-tangent constant-area swept pipes (`15.0 × 8.60 mm` outer — **23% slimmer**, `65.95 mm²` inner, `D_h = 8.23 mm`) turning smoothly `90°` (`R_turn = 9.0 mm`) straight at `(0, 0)`, finishing in sleek `6.15 mm`-tall `1.17 : 1` downward Coandă exit tips (`|Y| = 14.0 mm`). Tuned `1.20 mm` septum to `Y = -4.20 mm`. **Verified `+46.3%` higher airflow (`523k mm³/s`) AND `+45.0%` faster approach speed (`5.96 m/s`) than V2.1, `-15%` lighter (`13.64 g`), zero vanes, zero interferences, `6.2g` quadratic `tet10` FEM SF `208×` (`571.5 Hz`), upright support-free print on `Z = 2.95 mm`.** |

---

## 2. Risk Register & Mitigations

| Risk ID | Risk Description | Likelihood / Impact | Mitigation Implemented / Planned |
|---|---|---|---|
| `RSK-01` | **Thermal softening of PETG near bare heater block** (`~240 °C`) | Medium / High | Enforced `4.00 mm` radial air gap (`|Y_exit| = 14.0 mm`) with continuous high-speed cooling airflow across the exit lip; print in PETG (minimum) or ABS/ASA if running >245 °C without a silicone sock. |
| `RSK-02` | **Air leakage at open `-X` face of 3-sided U-collar** | Low / Medium | U-collar legs sit `0.20 mm` from `Top_Carriage_Mount` (`X = 35.8`) and clamp tightly via the 3rd-ear M3 lock bolt; optionally apply a `0.5 mm` Kapton/foam strip on the mount face. |
| `RSK-03` | **Internal ceiling bridge quality on curved `Z = 10.15 mm` pipe roof** | Low / Medium | `45°` upper internal bevels reduce the top horizontal span to just `7.6 mm`; enable `30–50%` bridge fan speed and `0.16 mm` layers in OrcaSlicer/PrusaSlicer for crisp, droop-free ceilings. |
| `RSK-04` | **Internal FDM stair-stepping degrading laminar boundary layer** | Low / Medium | Slice at **`0.16 mm` layer height**, glossy PETG/ABS/ASA, calibrated extrusion multiplier, 4 perimeters, zero supports. |

---

## 3. Bill of Materials (BOM)

| Qty | Item | Specification / Source |
|---|---|---|
| `1` | `Cooling_Duct_V3` | 3D-printed PETG/ABS/ASA (`13.6 g`) — [Cooling_Duct_V3.stl](../exports/Cooling_Duct_V3.stl) |
| `1` | `Top_Carriage_Mount` | 3D-printed PETG/ABS/ASA (`11.4 g`) — [Top_Carriage_Mount.stl](../exports/Top_Carriage_Mount.stl) |
| `1` | 4020 Radial Blower Fan | 24 V DC, `40 × 40 × 20 mm`, `28 × 19 mm` outlet, 3 mounting ears (e.g., GDSTime Dual Ball) |
| `2` | M3×10 mm SHCS | Carriage top mounting slots (`10 mm` pitch) |
| `2` | M3×25 mm SHCS + M3 Hex Nut | Upper 4020 blower ears (`34 mm` pitch, captive nut tracks in mount) |
| `1` | M3×28 mm SHCS + M3 Hex Nut *(or zip-tie)* | 3-part lock through `V3_Duct3rdEarTab` → Blower 3rd ear → `Top_Carriage_Mount` lower slot |

---

## 4. Recommended Slicer & Print Settings (V3 Upright)

| Setting | Recommended Value | Rationale |
|---|---|---|
| **Export File** | `exports/Cooling_Duct_V3.stl` or `exports/CBotN1_All_Printable_Parts_V3.3mf` | Already laid flat upright on `Z = 2.95 mm` print bed face |
| **Material** | Glossy PETG (or ABS/ASA for >245 °C hotend) | Smooth internal pipe finish + thermal safety |
| **Nozzle / Layer Height** | `0.40 mm` nozzle / **`0.16 mm` layers** (`0.20 mm` OK) | Minimizes internal boundary-layer roughness in `90°` bends |
| **Perimeters / Walls** | **4 perimeters** (`0.40 mm` width) | Airtight solid `1.20–1.40 mm` pipe walls + `1.81 mm` elbow heel |
| **Infill** | 20% Gyroid | Lightweight stiffness in elbow & collar |
| **Supports / Brim** | **Supports: OFF** \| Brim: Optional (`3 mm` outer skirt) | `45°` elbow heel, `45°` 3rd-ear gusset, `45°` pipe chamfers; only short `7.6 mm` internal top bridge |
| **Cooling (while printing PETG)** | 30%–50% fan on bridges & `28°` exit roof ramp | Keeps internal ceiling and nozzle exit lip razor-clean |
