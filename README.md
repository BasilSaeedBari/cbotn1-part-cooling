# CBotN1 Smooth Constant-Area 4020 Part-Cooling System (V3)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

An **open-source (MIT License), 3D-printable, zero-support, CFD- & FEM-verified** dual-opposed part-cooling system for the **CBotN1** printer, powered by a single **4020 24 V radial blower** (`~3.67 CFM`, `115 Pa` static pressure).

**V3** replaces V2's bulky manifold + sharp `90°` side chutes + protruding vanes with **twin sleek, constant-cross-section swept pipes (`8.6 mm` tall — 23% slimmer & 15% lighter)** that curve smoothly `90°` in `XY` directly at the nozzle tip and accelerate cleanly through a downward-tapered `1.17 : 1` Coandă exit — delivering **`+46%` more volumetric airflow** (`523k vs. 358k mm³/s`) and **`+45%` higher nozzle-approach airspeed** (`5.96 vs. 4.11 m/s`) than V2.1, with **zero internal vanes** and **zero protruding edges**.

| V3 Sleek Constant-Area Swept Pipe CAD | V3 Nozzle Convergence Slice (`X = 0`, `YZ` Plane) |
|---|---|
| ![Cooling Duct V3 Iso CAD](images/simulations/v3_cad_iso.png) | ![Cooling Duct V3 CFD Side X=0](images/simulations/v3_cfd_side_x0.png) |

---

## Evolution & Verified Performance (V2.0 → V2.1 → V3 Final)

All three revisions were simulated under the **exact same `0.75 mm` GPU Lattice-Boltzmann CFD model** driven by the real GDSTime 4020 24 V P–Q curve (`115 Pa` stall → `3.67 CFM` free delivery):

| Metric | V2.0 (Unvaned Box) | V2.1 (Vaned Side-Chute) | **V3 (Smooth Swept Pipes)** | V3 vs. V2.1 |
|---|---|---|---|---|
| **Arm Outer Height (Visual Slimness)** | `11.20 mm` | `11.20 mm` | **`8.60 mm` (`6.15 mm` at tip)** | **-23% slimmer!** |
| **Mass (PETG `1.27 g/cm³`)** | `16.09 g` | `16.05 g` | **`13.64 g`** (`10,737 mm³`) | **-15% lighter!** |
| **Watertight Geometry & Interferences** | `1` solid / `0` clips | `1` solid / `0` clips | **`1` solid (`143` faces) / `0` clips** | Cleaner B-rep |
| **FieldCraft Surface Check** | `valid: true` | `valid: true` | **`valid: true` (`0` warnings/defects)** | PASS |
| **4020 Volumetric Flow `Q` @ `ΔP`** | `548k mm³/s` (`1.16 CFM`) @ `85.2 Pa` | `358k mm³/s` (`0.76 CFM`) @ `95.6 Pa` | **`523k mm³/s` (`1.11 CFM`) @ `86.6 Pa`** | **`+46.3%` flow!** |
| **Front / Rear Symmetry (`X = 0`)** | `50.2% / 49.8%` | `49.94% / 50.06%` | **`50.47% / 49.53%`** | Balanced `±0.5%` |
| **Cross-Flow Skew `vx` at Approach** | `-4.77 m/s` (`-27°`) | `-0.37 m/s` (`-2.2°`) | **`-0.24 m/s` (`-2.4°`, zero vanes!)** | Vortex-free |
| **Speed at `(0, ±8.0, 3.0)` (Approach)** | `2.86 m/s` | `4.11 m/s` | **`5.96 m/s`** (`6.25 / 5.67 m/s`) | **`+45%` faster!** |
| **Speed at `(0, ±5.0, 1.5)` (5 mm from Tip)** | *(skewed off-center)* | `3.22 m/s` | **`4.47 m/s`** (`4.59 / 4.35 m/s`) | **`+39%` faster!** |
| **Speed Below Nozzle `(0, 0, -1.5)`** | — | — | **`2.58 m/s`** | Direct melt-pool |
| **6.2g Structural FEM (PETG)** | `0.0480 MPa` (SF `938×`), `2.30 µm` | `0.0426 MPa` (SF `1,055×`), `2.21 µm` | **`0.216 MPa` (SF `208×`), `2.46 µm`** | Ultra-rigid |
| **Modal FEM (1st Natural Frequency)** | `965.0 Hz` | `983.7 Hz` | **`571.5 Hz`** (`3.8×` above `150 Hz`) | Resonance-free |
| **Print Orientation (Zero Supports)** | Flat `+X` (`57.55 mm`) | Flat `+X` (`57.55 mm`) | **Flat bottom `Z = 2.95 mm` (upright)** | Support-free PETG |

---

## V3 Simulation Gallery

### 1. 3D Lattice-Boltzmann CFD (`simulations/Cooling_Duct_V3_CFD.fieldcraft`)

Simulated in **FieldCraft** (`501,760` cubic cells, `0.75 mm` spacing, Air `20 °C`, HRR + Smagorinsky `C = 0.18` on NVIDIA GTX 1050 Ti GPU, `9,143` steps to `t = 0.032 s`, `max_mach = 0.093`, real GDSTime 4020 P–Q curve):

| Top-Down Exit Velocity (`Z = 6.0 mm`) | Bottom-Up Nozzle Impingement (`Z = 2.0 mm`) |
|---|---|
| ![V3 Top-Down Velocity Slice](images/simulations/v3_cfd_top_z6.png) | ![V3 Bottom-Up Nozzle Velocity](images/simulations/v3_cfd_bottom_z2.png) |
| *Smooth `G1`-tangent twin pipes eliminate sharp `90°` corners and deliver `8.28 / 8.13 m/s` (`50.5 / 49.5%`) centerline exits without internal vanes.* | *Looking up at the brass nozzle tip (`Z = 2.0 mm`): twin high-speed laminar cores cradle the orifice symmetrically from Front and Rear.* |

| Static Pressure Field (`Z = 6.0 mm`) | Isometric Full-Assembly Flow View |
|---|---|
| ![V3 Pressure Field](images/simulations/v3_cfd_pressure_z6.png) | ![V3 CFD Iso View](images/simulations/v3_cfd_iso.png) |
| *Smooth monotonic pressure drop (`86.6 Pa` blower rise, zero choke shock across pipes).* | *Low-profile `8.6 mm` swept pipes integrated with 3-sided U-collar, 4020 blower, and `Top_Carriage_Mount`.* |

---

### 2. Structural & Modal FEM (`simulations/Cooling_Duct_V3_FEM.fieldcraft`)

Simulated in **FieldCraft** on **`54,845` quadratic `tet10` elements (`96,302` nodes, `0` invalid)** with as-printed PETG (`E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`), fixed at the 3-sided U-collar pocket walls, blower shelf, and 3rd-ear M3 bolt bore under a worst-case `6.2g` (`[42.4, 42.4, -9.81] m/s²`) CoreXY diagonal acceleration:

| Von Mises Stress (`max = 0.216 MPa`, SF `208×`) | Mode 1 Natural Frequency (`571.5 Hz`) |
|---|---|
| ![V3 FEM Von Mises Stress](images/simulations/v3_fem_stress.png) | ![V3 FEM Mode 1](images/simulations/v3_fem_mode1.png) |

| Exaggerated Deflection (`max = 2.46 µm`) | V3 Front Nozzle Profile CAD |
|---|---|
| ![V3 FEM Displacement](images/simulations/v3_fem_disp.png) | ![V3 CAD Nozzle Front](images/simulations/v3_cad_nozzle_front.png) |

---

## Repository Structure

```text
CBotN1/
├── LICENSE                                          # MIT Open-Source License
├── README.md                                        # Project overview, V2→V3 comparison & simulation gallery
├── Toolhead redesign.sc                             # Master parametric SolidCraft CAD (V1/V2 preserved suppressed; V3 active)
├── docs/                                            # SEPM Engineering Documentation Suite
│   ├── 01_SRS_Requirements.md                       # System Requirements Specification (REQ-* matrix)
│   ├── 02_SDD_System_Design.md                      # System Design Document (V3 constant-area swept pipes & math)
│   ├── 03_VVP_Verification_and_Validation.md        # Verification & Validation Report (V2.0 vs V2.1 vs V3 CFD & FEM)
│   ├── 04_PMP_Project_Log_and_Build_Guide.md        # Revision log (V1→V2→V3), Risk Register, BOM & print guide
│   └── archive/                                     # Original V1/V2 draft specs & legacy OpenSCAD model
├── exports/                                         # Ready-to-print STL/3MF & neutral STEP CAD files
│   ├── Cooling_Duct_V3.stl                          # Print-ready V3 duct (laid flat on Z = 2.95 mm bottom face)
│   ├── Cooling_Duct_V3.step                         # Final watertight V3 STEP solid
│   ├── Cooling_Duct_V3_CFD_Scene.step               # V3 Duct + Mount + Blower + Nozzle + Heater Block CFD scene
│   ├── CBotN1_All_Printable_Parts_V3.3mf            # Combined print plate (Mount + Duct V3 + Fit Coupon laid flat)
│   ├── CBotN1_Printable_Assembly_V3.step            # Complete 3-part printable assembly STEP
│   ├── Top_Carriage_Mount.stl / .step               # FEM-verified 4020 vertical blower mount
│   ├── Blower_4020_Parametric.stl / .step           # Calibrated 4020 radial blower model
│   ├── Fit_Check_Coupon.stl / .step                 # 10-minute carriage/collar fit-check gauge
│   ├── archive_v1/                                  # Archived V1 duct exports
│   └── archive_v2/                                  # Archived V2.0/V2.1 duct exports
├── simulations/                                     # FieldCraft FEM & CFD project files (ignored by Git >100 MB)
│   ├── README.md                                    # Simulation inventory & reproduction guide
│   ├── Cooling_Duct_V3_CFD.fieldcraft               # V3 3D GPU Lattice-Boltzmann CFD model & results (local)
│   └── Cooling_Duct_V3_FEM.fieldcraft               # V3 6.2g Static + Modal quadratic tet10 FEM (local)
└── images/
    ├── simulations/                                 # V2 & V3 CAD, CFD & FEM renders referenced in docs
    └── reference/                                   # Physical caliper/ruler photos & Fan V1/V2 fit checks
```

---

## Quick-Start: Printing & Assembly

1. **Slice & Print (`exports/Cooling_Duct_V3.stl` & `exports/Top_Carriage_Mount.stl` — or `exports/CBotN1_All_Printable_Parts_V3.3mf`):**
   - **Material:** Glossy PETG, ABS, or ASA (smooth internal walls minimize friction loss; avoid PLA near the bare `~240 °C` heater block).
   - **Orientation:** Already oriented **flat upright on its `Z = 2.95 mm` bottom face** in the `.stl` and `.3mf` exports — **supports OFF** (`45°` elbow heel, `45°` 3rd-ear gusset, `45°` pipe chamfers, short `7.6 mm` internal top bridge).
   - **Settings:** `0.40 mm` nozzle, **`0.16 mm` layer height** (recommended for smooth internal curved bends; `0.20 mm` works), **4 perimeters (`1.40–1.60 mm`)**, 20% gyroid infill, calibrated flow rate, `30–50%` bridge cooling for PETG.
2. **Hardware BOM:**
   - `1×` 4020 24 V Radial Blower (`28 × 19 mm` outlet, 3 mounting ears)
   - `2×` M3×10 mm socket head screws (`Top_Carriage_Mount` to carriage top)
   - `2×` M3×25 mm screws + `2×` M3 hex nuts (upper 4020 blower ears into captive nut tracks)
   - `1×` M3×28 mm screw + `1×` M3 hex nut *(or zip-tie)* through **`V3_Duct3rdEarTab`** → **4020 3rd lower ear** → **`Top_Carriage_Mount`** lower slot
3. **Assembly Check:** Seat the 4020 outlet into the 3-sided U-collar flush against `Top_Carriage_Mount` (`X = 35.8 mm`), tighten the 3rd-ear M3 lock bolt, and confirm `~2.95 mm` duct-to-bed clearance and `≥ 4.0 mm` radial air gap around the bare heater block before homing.

---

## Documentation Index (SEPM)

- **[01 — System Requirements Specification (SRS)](docs/01_SRS_Requirements.md):** Functional, aerodynamic, thermal, mechanical, keep-out, and DfAM requirements (`REQ-*`).
- **[02 — System Design Document (SDD)](docs/02_SDD_System_Design.md):** V3 constant-area `G1`-tangent swept pipe architecture, downward Coandă exit geometry, and SolidCraft feature tree.
- **[03 — Verification & Validation Report (VVP)](docs/03_VVP_Verification_and_Validation.md):** Complete V2.0 vs. V2.1 vs. V3 CFD & FEM benchmark tables, probe data, and physical validation protocol.
- **[04 — Project Management Plan & Build Guide (PMP)](docs/04_PMP_Project_Log_and_Build_Guide.md):** V1→V2→V3 change log, risk register, BOM, and slicing/assembly instructions.

---

## License

This project — including all parametric CAD models, print exports (`.stl`, `.3mf`, `.step`), simulation documentation, and renders — is **open source** and released under the **[MIT License](LICENSE)**. You are free to use, print, modify, and redistribute it with attribution.
