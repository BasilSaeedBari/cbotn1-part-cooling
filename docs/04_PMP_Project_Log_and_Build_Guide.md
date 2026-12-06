# 04 — Project Management Plan, Revision Log & Build Guide (PMP)

**Project:** CBotN1 Balanced Dual-Opposed 4020 Part-Cooling System  
**Document ID:** `CBOTN1-PMP-002` | **Revision:** `2.0` | **Date:** `2026-12-06`

---

## 1. Engineering Revision History

| Revision | Milestone | Key Changes & Outcomes |
|---|---|---|
| **V1.0** | Initial Dual-Opposed Duct | Built `Top_Carriage_Mount` (FEM-verified: `0.106 MPa`, `1,044 Hz`), `Blower_4020_Parametric` (calibrated against `images/reference/Fan_V2/`), and `Cooling_Duct` V1. Identified 3 blockers: 90° flat plenum slam, misaligned exit tangents, and self-intersecting NURBS triangles in `FrontArmOuterLoft` rejected by FieldCraft CFD. |
| **V2.0-rc1** | Zero-Twist Architecture & 3-Sided U-Collar | Replaced twisted V1 lofts with 4-stage single-plane geometry (`XZ` `R13.3/R14.0` elbow + parallel-`YZ` swept arms + linear tapered headers + analytic `26.5°` throats). Added `R20.35 mm` scroll relief cut and `+X` bed-flush `Duct3rdEarTab`. Fixed SolidCraft symmetric-extrude total-distance bug discovered in Pass 1 CFD, eliminating elbow leaks and achieving `50.2% / 49.8%` Front/Rear flow balance. |
| **V2.0 (Final)** | Fin Removal, Clean Simulations & SEPM Release | Trimmed upper-back `V2_ThroatOuterSketch` corners to `(±20.0, 11.03)` removing the two stray triangular fins. Verified `0` interferences, `mesh.surface.check` = `valid: true`, 3D GPU CFD (`10.1 m/s` mean / `11.1 m/s` peak, `50.2/49.8` balance), and `6.2g` PETG FEM (`0.0480 MPa`, SF `938×`, `965 Hz`). |
| **V2.1 (Current Release)** | Curved Closer Fangs + Internal Turning Vanes | Analyzed lobster-claw closer-nozzle trade-off vs. bare-block PETG thermal floor. Pulled mouths inward to `|Y| = 15.0 mm` (`27.0°`, `Z_min = 2.95 mm`, `Z_hit = -1.32 mm`), curved both tapered fangs inward, and added `2` curved `1.05 mm` internal turning vanes per nozzle (`V2_FrontTurningVanes`, `V2_RearTurningVanes`). CFD confirmed **-92% cross-flow skew** (`-27° → -2.2°`, `0.2°` at `5 mm`), **+44% higher approach velocity** (`4.11 vs 2.86 m/s`), **`49.94/50.06%`** symmetry, and stronger `6.2g` FEM (**`0.0426 MPa`**, SF **`1,055×`**, **`983.7 Hz`**). |

---

## 2. Risk Register & Mitigations

| Risk ID | Risk Description | Likelihood / Impact | Mitigation Implemented / Planned |
|---|---|---|---|
| `RSK-01` | **Thermal softening of PETG near bare heater block** (`~240 °C`) | Medium / High | Enforced `≥ 4.92 mm` radial air gap (`> 4.5 mm` spec); upper jet boundary misses heater block (`Z = 4.92 < 5.0`); print in PETG (minimum) or ABS/ASA if printing high-temp materials (>245 °C) without a silicone sock. |
| `RSK-02` | **Air leakage at open `-X` face of 3-sided U-collar** | Low / Medium | U-collar legs terminate `0.20 mm` from `Top_Carriage_Mount` (`X = 35.8`) and clamp tightly via the 3rd-ear M3 lock bolt; optionally add a `0.5 mm` thin Kapton/silicone strip on the mount face during assembly. |
| `RSK-03` | **`-X` cross-flow skew (`~26°`) from unvaned nozzle throats** | Medium / Low | Documented in `03_VVP`; baseline still delivers `10.1 m/s` symmetric `50.2/49.8` flow with strong nozzle coverage. Planned as optional **V2.1** (`2` curved `1.26 mm` vanes per side, widening `v2_slot_w` to `20.0 mm`). |
| `RSK-04` | **Internal FDM stair-stepping degrading laminar boundary layer** | Low / Medium | Slice at **`0.16 mm` layer height** (not `0.28 mm`), glossy filament, calibrated extrusion multiplier, 4 perimeters (`1.68 mm`), zero supports. |

---

## 3. Bill of Materials (BOM)

| Qty | Item | Specification / Source |
|---|---|---|
| `1` | `Cooling_Duct_V2` | 3D-printed PETG/ABS/ASA (`16.1 g`) — [Cooling_Duct_V2.stl](../exports/Cooling_Duct_V2.stl) |
| `1` | `Top_Carriage_Mount` | 3D-printed PETG/ABS/ASA (`11.4 g`) — [Top_Carriage_Mount.stl](../exports/Top_Carriage_Mount.stl) |
| `1` | 4020 Radial Blower Fan | 24 V DC, `40 × 40 × 20 mm`, `28 × 19 mm` outlet, 3 mounting ears (e.g., GDSTime Dual Ball) |
| `2` | M3×10 mm SHCS | Carriage top mounting slots (`10 mm` pitch) |
| `2` | M3×25 mm SHCS + M3 Hex Nut | Upper 4020 blower ears (`34 mm` pitch, captive nut tracks in mount) |
| `1` | M3×28 mm SHCS + M3 Hex Nut *(or zip-tie)* | 3-part lock through `Duct3rdEarTab` → Blower 3rd ear → `Top_Carriage_Mount` lower slot |

---

## 4. Recommended Slicer & Print Settings

| Setting | Recommended Value | Rationale |
|---|---|---|
| **Export File** | `exports/Cooling_Duct_V2.stl` or `exports/CBotN1_All_Printable_Parts_V2.3mf` | Already laid flat on `+X` print bed face |
| **Material** | Glossy PETG (or ABS/ASA for >245 °C hotend) | Smooth internal surface finish + thermal margin |
| **Nozzle / Layer Height** | `0.40 mm` nozzle / **`0.16 mm` layers** (`0.20 mm` OK) | Minimizes internal boundary-layer stair-stepping |
| **Perimeters / Walls** | **4 perimeters** (`0.42 mm` width = `1.68 mm` exact) | Watertight solid walls with zero gap-fill blobs |
| **Infill** | 20% Gyroid | Lightweight stiffness in elbow heel & collar |
| **Supports / Brim** | **Supports: OFF** \| Brim: Optional (`3 mm` skirt) | All overhangs `≤ 45°` (only `4.2 mm` micro-bridge at `-X` slot tip) |
| **Cooling (while printing PETG)** | 30%–50% fan on bridges/overhangs | Keeps the `4.2 mm` internal throat end-cap crisp |

---

## 5. Planned Next Milestone (V2.1 — Optional)

- Add **2 curved internal nozzle straightening vanes per side** (`1.26 mm` thick, `42°` upstream scoop curving to `0°` / `±5°` outer toe-out, bumping `v2_slot_w` from `18.0` to `20.0 mm` to preserve `~147 mm²` net exit area) and run an A/B comparison in `simulations/Cooling_Duct_V2_CFD.fieldcraft`.
