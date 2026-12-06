# CBotN1 Smooth Constant-Area 4020 Part-Cooling System (V3.2)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

An **open-source (MIT License), 3D-printable, zero-support, CFD- & FEM-verified** dual-opposed part-cooling system for the **CBotN1** printer, powered by a single **4020 24 V radial blower** (`~3.67 CFM`, `115 Pa` static pressure).

**V3.2** combines **ultra-slim `7.5 mm` constant-cross-section swept pipes (-33% slimmer than V2.1)** with the **`≤ 11°` laminar convergence rule (`9.35°`, `0°` lateral flare)** and a **multi-segment `0° → 14° → 28°` curved downward exit bend** — eliminating bare heater-block spill (`0.06–0.37 m/s` ambient calm), boosting **nozzle-tip cooling impingement pressure by `+146%` (`14.52 Pa` vs. `5.90 Pa`)**, achieving **`11.89 m/s` peak jet velocity**, and doubling structural safety factor (**SF `450×`**) with **zero internal vanes** and **zero supports**.

| V3.2 Ultra-Slim Swept Pipe CAD | V3.2 Nozzle Convergence (`X = 0` — Zero Heater-Block Spill!) |
|---|---|
| ![Cooling Duct V3.2 Iso CAD](images/simulations/v32_cad_iso.png) | ![Cooling Duct V3.2 CFD Side X=0](images/simulations/v32_cfd_side_x0.png) |

---

## Evolution & Verified Performance (V2.0 → V2.1 → V3.1 → V3.2 Final)

All four revisions were simulated under the **exact same `0.75 mm` GPU Lattice-Boltzmann CFD model** driven by the real GDSTime 4020 24 V P–Q curve (`115 Pa` stall → `3.67 CFM` free delivery):

| Metric | V2.0 (Unvaned Box) | V2.1 (Vaned Chute) | V3.1 (Roof-Ramp Pipes) | **V3.2 (`≤ 11°` Taper + `28°` Bend)** |
|---|---|---|---|---|
| **Pipe Outer Height (Slimness)** | `11.20 mm` | `11.20 mm` | `8.60 mm` | **`7.50 mm` (-33% vs V2.1!)** |
| **Mass (PETG `1.27 g/cm³`)** | `16.09 g` | `16.05 g` | `13.64 g` | **`13.95 g`** (`10,987 mm³`) |
| **Watertight & Interferences** | `1` solid / `0` clips | `1` solid / `0` clips | `1` solid / `0` clips | **`1` solid / `0` clips (`0` warnings)** |
| **Internal Turning Vanes** | `0` | `2` / side (protruding) | `0` | **`0` (pure curved bend)** |
| **Exit Convergence Angle** | `~14°` | `~14°` | `23.4°` (`> 11°`) | **`9.35°` (passes `≤ 11°` / `2.6×` rule!)** |
| **4020 Volumetric Flow `Q` @ `ΔP`** | `548k mm³/s` @ `85.2 Pa` | `358k mm³/s` @ `95.6 Pa` | `523k mm³/s` @ `86.6 Pa` | **`442k mm³/s` (`+24%` vs V2.1) @ `91.0 Pa`** |
| **Global Peak Jet Speed** | `11.12 m/s` | `11.87 m/s` | `11.54 m/s` | **`11.89 m/s` (highest!)** |
| **Heater-Block Side Spill (`Z = 6..10`)** | Low | Low | Upward plumes | **`0.06 – 0.37 m/s` (ZERO spill!)** |
| **Nozzle-Tip Stagnation Pressure `(0, 0, -0.5)`** | — | — | `5.90 Pa` | **`14.52 Pa` (`+146%` vs V3.1!!)** |
| **Melt-Pool Pressure `(0, 0, -1.5)`** | — | — | `8.89 Pa` | **`14.26 Pa` (`+60%` vs V3.1!!)** |
| **6.2g Structural FEM (PETG)** | `0.048 MPa` (SF `938×`) | `0.043 MPa` (SF `1,055×`) | `0.216 MPa` (SF `208×`) | **`0.100 MPa` (SF `450×`), `2.50 µm`** |
| **Modal FEM (1st Natural Mode)** | `965.0 Hz` | `983.7 Hz` | `571.5 Hz` | **`495.1 Hz` (`3.3×` above `150 Hz`)** |
| **Print Orientation (Zero Supports)** | Flat `+X` | Flat `+X` | Flat bottom `Z = 2.95` | **Flat bottom `Z = 2.95 mm` (upright)** |

---

## V3.2 Aerodynamic Principles & Simulation Gallery

### 1. Laminar Design Rules Applied in V3.2

| `≤ 11°` Convergence (`2.6×` Run Rule) | Curved Angle-Change Exit Bend | V3.2 Internal Cutaway (`X = 0`) |
|---|---|---|
| ![11-Degree Taper Rule](images/reference/aero_rule_11deg_taper.jpg) | ![Curved Angle Change](images/reference/aero_rule_curved_angle_change.png) | ![V3.2 Cutaway X=0](images/simulations/v32_cad_section_x0.png) |

### 2. 3D Lattice-Boltzmann CFD (`simulations/Cooling_Duct_V3_2_CFD.fieldcraft`)

Simulated in **FieldCraft** (`501,760` cubic cells, `0.75 mm` spacing, Air `20 °C`, HRR + Smagorinsky `C = 0.18` on NVIDIA GTX 1050 Ti GPU, `9,143` steps to `t = 0.032 s`, real GDSTime 4020 P–Q curve):

| Bottom-Up Nozzle Cooling Halo (`Z = 1.2 mm`) | Top-Down Flow Slice (`Z = 5.0 mm`) |
|---|---|
| ![V3.2 Bottom-Up Nozzle Halo](images/simulations/v32_cfd_bottom_z1.png) | ![V3.2 Top Velocity Slice](images/simulations/v32_cfd_top_z5.png) |
| *Looking up at the brass nozzle tip (`Z = 1.2 mm`): coherent yellow-green laminar beams wrap the orifice (`14.52 Pa` stagnation core — `+146%` vs. V3.1) with zero air wasted upward on the heater block.* | *Smooth `G1`-tangent `7.5 mm` pipes turn `90°` cleanly with zero sudden lateral flare (`W_in = 13.8 mm` constant) and zero internal vanes.* |

### 3. Structural & Modal FEM (`simulations/Cooling_Duct_V3_2_FEM.fieldcraft`)

Simulated in **FieldCraft** on **`44,425` quadratic `tet10` elements (`81,543` nodes, `0` invalid)** with as-printed PETG (`E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`), fixed at the 3-sided U-collar pocket walls, blower shelf, and 3rd-ear M3 bolt bore under a worst-case `6.2g` (`[42.4, 42.4, -9.81] m/s²`) CoreXY diagonal acceleration:

| Von Mises Stress (`max = 0.100 MPa`, SF `450×`) | Mode 1 Natural Frequency (`495.1 Hz`) |
|---|---|
| ![V3.2 FEM Von Mises Stress](images/simulations/v32_fem_stress.png) | ![V3.2 FEM Mode 1](images/simulations/v32_fem_mode1.png) |

---

## Repository Structure

```text
CBotN1/
├── LICENSE                                          # MIT Open-Source License
├── README.md                                        # Project overview, V2→V3.2 comparison & simulation gallery
├── Toolhead redesign.sc                             # Master parametric SolidCraft CAD (V1/V2/V3.1 suppressed; V3.2 active)
├── docs/                                            # SEPM Engineering Documentation Suite
│   ├── 01_SRS_Requirements.md                       # System Requirements Specification (incl. REQ-AERO-06/07)
│   ├── 02_SDD_System_Design.md                      # System Design Document (11° taper & 0°→14°→28° curved bend)
│   ├── 03_VVP_Verification_and_Validation.md        # Verification & Validation Report (V2.0 vs V2.1 vs V3.1 vs V3.2)
│   ├── 04_PMP_Project_Log_and_Build_Guide.md        # Revision log (V1→V3.2), Risk Register, BOM & print guide
│   └── archive/                                     # Original V1/V2 draft specs & legacy OpenSCAD model
├── exports/                                         # Ready-to-print STL/3MF & neutral STEP CAD files
│   ├── Cooling_Duct_V3_2.stl                        # Print-ready V3.2 duct (flat upright on Z = 2.95 mm base)
│   ├── Cooling_Duct_V3_2.step                       # Final watertight V3.2 STEP solid
│   ├── Cooling_Duct_V3_2_CFD_Scene.step             # V3.2 Duct + Mount + Blower + Nozzle + Heater Block CFD scene
│   ├── CBotN1_All_Printable_Parts_V3_2.3mf          # Combined print plate (Mount + Duct V3.2 + Fit Coupon)
│   ├── CBotN1_Printable_Assembly_V3_2.step          # Complete 3-part printable assembly STEP
│   ├── Top_Carriage_Mount.stl / .step               # FEM-verified 4020 vertical blower mount
│   ├── Blower_4020_Parametric.stl / .step           # Calibrated 4020 radial blower model
│   ├── Fit_Check_Coupon.stl / .step                 # 10-minute carriage/collar fit-check gauge
│   ├── archive_v1/                                  # Archived V1 duct exports
│   ├── archive_v2/                                  # Archived V2.0/V2.1 duct exports
│   └── archive_v3_1/                                # Archived V3.1 (high-Q roof-ramp) duct exports
├── simulations/                                     # FieldCraft FEM & CFD project files (ignored by Git >100 MB)
│   ├── README.md                                    # Simulation inventory & reproduction guide
│   ├── Cooling_Duct_V3_2_CFD.fieldcraft             # V3.2 3D GPU Lattice-Boltzmann CFD model & results (local)
│   └── Cooling_Duct_V3_2_FEM.fieldcraft             # V3.2 6.2g Static + Modal quadratic tet10 FEM (local)
└── images/
    ├── simulations/                                 # V2, V3.1 & V3.2 CAD, CFD & FEM renders referenced in docs
    └── reference/                                   # Calibration photos & aerodynamic design rule diagrams
```

---

## Quick-Start: Printing & Assembly

1. **Slice & Print (`exports/Cooling_Duct_V3_2.stl` & `exports/Top_Carriage_Mount.stl` — or `exports/CBotN1_All_Printable_Parts_V3_2.3mf`):**
   - **Material:** Glossy PETG, ABS, or ASA (smooth internal walls minimize friction loss; avoid PLA near the bare `~240 °C` heater block).
   - **Orientation:** Already oriented **flat upright on its `Z = 2.95 mm` bottom face** — **supports OFF** (`45°` elbow heel, `45°` 3rd-ear gusset, `45°` pipe chamfers, flat bottom across the entire `0°→14°→28°` nozzle bend).
   - **Settings:** `0.40 mm` nozzle, **`0.16 mm` layer height**, **4 perimeters**, 20% gyroid infill, calibrated flow rate, `30–50%` bridge cooling for PETG.
2. **Hardware BOM:**
   - `1×` 4020 24 V Radial Blower (`28 × 19 mm` outlet, 3 mounting ears)
   - `2×` M3×10 mm SHCS (`Top_Carriage_Mount` to carriage top)
   - `2×` M3×25 mm SHCS + `2×` M3 hex nuts (upper 4020 blower ears into captive nut tracks)
   - `1×` M3×28 mm SHCS + `1×` M3 hex nut *(or zip-tie)* through **`V32_Duct3rdEarTab`** → **4020 3rd lower ear** → **`Top_Carriage_Mount`** lower slot
3. **Assembly Check:** Seat the 4020 outlet into the 3-sided U-collar flush against `Top_Carriage_Mount` (`X = 35.8 mm`), tighten the 3rd-ear M3 lock bolt, and confirm `~2.95 mm` duct-to-bed clearance before homing.

---

## Documentation Index (SEPM)

- **[01 — System Requirements Specification (SRS)](docs/01_SRS_Requirements.md):** Functional, aerodynamic (`REQ-AERO-01..07` incl. `≤ 11°` taper & zero heater-block spill), thermal, mechanical, keep-out, and DfAM requirements.
- **[02 — System Design Document (SDD)](docs/02_SDD_System_Design.md):** V3.2 constant-area swept pipe architecture, `≤ 11°` taper math, `0° → 14° → 28°` curved downward exit stations, and SolidCraft feature tree.
- **[03 — Verification & Validation Report (VVP)](docs/03_VVP_Verification_and_Validation.md):** Complete 4-way V2.0 vs. V2.1 vs. V3.1 vs. V3.2 CFD & FEM benchmark, heater-block isolation probe table, and physical validation protocol.
- **[04 — Project Management Plan & Build Guide (PMP)](docs/04_PMP_Project_Log_and_Build_Guide.md):** V1→V3.2 change log, risk register, BOM, and slicing/assembly instructions.

---

## License

This project — including all parametric CAD models, print exports (`.stl`, `.3mf`, `.step`), simulation documentation, and renders — is **open source** and released under the **[MIT License](LICENSE)**. You are free to use, print, modify, and redistribute it with attribution.
