# CBotN1 Balanced Dual-Opposed 4020 Part-Cooling System (V2.1)

A **3D-printable, zero-support, CFD- & FEM-verified** dual-opposed part-cooling system for the **CBotN1** printer, powered by a single **4020 24 V radial blower** (`~3.67 CFM`, `115 Pa` static pressure). Features a smooth converging elbow, `47/53` internal splitter septum, inward-curved fangs, and **curved internal nozzle turning vanes** that eliminate cross-flow skew and focus twin `11.9 m/s` jets dead-center under the nozzle tip.

![CBotN1 V2 Full Toolhead Assembly](images/simulations/cad_v2_full_assembly.png)

---

## Highlights & Verified Performance

| Metric | Verified Result (V2.1 Final) | Requirement | Status |
|---|---|---|---|
| **Watertight Geometry** | `1` solid, `224` faces, `12,647 mm³` (**`16.05 g`** PETG) | 1 watertight solid | PASS |
| **FieldCraft Surface Check** | **`valid: true`**, `0` self-intersections, `0` defects | 0 mesh defects | PASS |
| **Clearance / Interference** | **`0` interferences** across all 11 bodies (mount, blower, 9 keep-outs) | 0 clips | PASS |
| **Bed & Thermal Clearances** | Bed **`Z_min = 2.95 mm`** \| Bare block gap **`≥ 4.4–4.9 mm`** (`|Y_mouth| = 15.0`) | `Z ≥ 2.8`, safe PETG gap | PASS |
| **3D CFD Front / Rear Split** | **`49.94%` Front / `50.06%` Rear** (`9.02` vs. `9.04 m/s` at `X = 0`) | `50/50 ± 5%` | PASS |
| **3D CFD Peak Jet Velocity** | **`11.87 m/s` peak** (`9.03 m/s` centerline exit, `4.11 m/s` at `8 mm`, `3.22 m/s` at `5 mm`) | High velocity, +44% vs V2.0 | PASS |
| **3D CFD Cross-Flow Skew** | **`-0.37 m/s` (`-2.2°` at exit; `0.2°` at `5 mm` from nozzle!)** | Eliminated `-27°` V2.0 skew | PASS |
| **Structural FEM (6.2g PETG)** | **`0.0426 MPa`** max von Mises (**SF = `1,055×`**), **`2.21 µm`** max deflection | SF `> 2×`, rigid | PASS |
| **Modal FEM (PETG)** | **1st natural mode = `983.7 Hz`** (2nd: `1,018.6 Hz`, 3rd: `1,174.0 Hz`) | Far above `40–150 Hz` | PASS |
| **3D Printability (DfAM)** | Flat `+X = +57.55 mm` print face, **zero supports**, `≥ 1.68 mm` walls | Support-free PETG | PASS |

---

## Simulation Results

### 1. 3D Lattice-Boltzmann CFD — Airflow Convergence & Streamlines

Simulated in **FieldCraft** (`simulations/Cooling_Duct_V2_CFD.fieldcraft`) using Air at `25 °C`, `408,576` cubic cells (`0.75 mm` spacing), HRR + Smagorinsky turbulence on GPU, driven by the real GDSTime 4020 P–Q curve (`0 CFM → 115 Pa`, `3.67 CFM → 0 Pa`), with the brass nozzle, bare heater block, and a simulated build/part plane at `Z = -1.5 mm`:

| Nozzle Convergence Slice (`X = 0`, `YZ` Plane) | Isometric Airflow Streamlines |
|---|---|
| ![Nozzle Jet Convergence at X=0](images/simulations/cfd_v2_nozzle_convergence.png) | ![Isometric CFD Streamlines](images/simulations/cfd_v2_iso_streamlines.png) |
| *Twin symmetric `27.0°` jets (`11.9 m/s` peak) clear the bare heater block and converge dead-center (`0.2°` skew!) under the brass nozzle tip (`Z = -1.32 mm`), delivering **+44% higher approach velocity** (`4.11 vs 2.86 m/s`) than unvaned V2.0.* | *3D velocity streamlines from the 4020 bore (`392 mm²`) splitting `49.94% / 50.06%` around the internal septum into both inward-curved fangs.* |

| Top-Down Streamlines (`Z = 8.5 mm`) | Smooth Swept Elbow Section (`Y = -10 mm`) |
|---|---|
| ![Top-Down CFD Streamlines](images/simulations/cfd_v2_top_streamlines.png) | ![Elbow Section Velocity](images/simulations/cfd_v2_elbow_section.png) |
| *Zero collar/elbow leakage; strictly monotonic convergence (`392 → 151 mm²`, `2.59 : 1` contraction ratio).* | *Smooth `R13.3 mm` outer back arc & `R14.0 mm` inner curve eliminate V1's 90° flat-floor recirculation bubble (`0.2 Pa` turn loss).* |

---

### 2. Structural & Modal FEM (PETG, 6.2g Worst-Case Dynamic Acceleration)

Simulated in **FieldCraft** (`simulations/Cooling_Duct_V2_FEM.fieldcraft`) on `55,671` valid tetrahedral elements (`PETG`: `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`), fixed at the 3-sided U-collar pocket and stop ledges under a worst-case `6.2g` (`[-35, -35, -35] m/s²`) diagonal acceleration:

| Von Mises Stress (`max = 0.0426 MPa`, SF `1,055×`) | Exaggerated Deflection (`max = 2.21 µm`, 2500× scale) |
|---|---|
| ![FEM Von Mises Stress](images/simulations/fem_v2_von_mises.png) | ![FEM Displacement Contour](images/simulations/fem_v2_displacement.png) |

| Clean Fin-Free V2 Duct CAD | Existing `Top_Carriage_Mount` FEM (`0.106 MPa`, `1,044 Hz`) |
|---|---|
| ![V2 Duct Front Iso CAD](images/simulations/cad_v2_duct_front_iso.png) | ![Top Carriage Mount FEM](images/simulations/fem_top_mount_von_mises.png) |

---

## Repository Structure

```text
CBotN1/
├── README.md                                        # Project overview, simulation gallery & quick-start
├── Toolhead redesign.sc                             # Master parametric SolidCraft CAD assembly
├── docs/                                            # SEPM Engineering Documentation Suite
│   ├── 01_SRS_Requirements.md                       # System Requirements Specification (REQ-* matrix)
│   ├── 02_SDD_System_Design.md                      # System Design Document (4-stage fold & CAD spec)
│   ├── 03_VVP_Verification_and_Validation.md        # Verification & Validation Report (CFD, FEM, physical tests)
│   ├── 04_PMP_Project_Log_and_Build_Guide.md        # Revision log (V1→V2), Risk Register, BOM & print guide
│   └── archive/                                     # Original V1/V2 draft specs & legacy OpenSCAD model
├── exports/                                         # Ready-to-print STL/3MF & neutral STEP CAD files
│   ├── Cooling_Duct_V2.stl                          # Print-ready duct (laid flat on +X print bed face)
│   ├── Cooling_Duct_V2.step                         # Final watertight STEP solid
│   ├── Cooling_Duct_V2_CFD_Scene.step               # Duct + Nozzle + Heater Block CFD scene
│   ├── Top_Carriage_Mount.stl / .step               # FEM-verified 4020 vertical blower mount
│   ├── Blower_4020_Parametric.stl / .step           # Calibrated 4020 radial blower model
│   ├── Fit_Check_Coupon.stl / .step                 # 10-minute carriage/collar fit-check gauge
│   ├── CBotN1_All_Printable_Parts_V2.3mf            # Combined print plate (Mount + Duct V2 laid flat)
│   ├── CBotN1_Printable_Assembly_V2.step            # Complete 3-part assembly STEP
│   └── archive_v1/                                  # Archived V1 duct exports
├── simulations/                                     # FieldCraft FEM & CFD project files
│   ├── Cooling_Duct_V2_CFD.fieldcraft               # 3D GPU Lattice-Boltzmann CFD model & results
│   └── Cooling_Duct_V2_FEM.fieldcraft               # 6.2g Static + Modal FEM model & results
└── images/
    ├── simulations/                                 # Final CAD, CFD & FEM renders referenced in docs
    └── reference/                                   # Physical caliper/ruler photos & Fan V1/V2 fit checks
```

---

## Quick-Start: Printing & Assembly

1. **Slice & Print (`exports/Cooling_Duct_V2.stl` & `exports/Top_Carriage_Mount.stl` — or `CBotN1_All_Printable_Parts_V2.3mf`):**
   - **Material:** Glossy PETG, ABS, or ASA (avoid matte filaments that increase internal wall roughness; avoid PLA due to `~200–250 °C` bare heater block proximity).
   - **Orientation:** Already oriented flat on the `+X` print bed face in the `.stl` and `.3mf` exports — **supports OFF**.
   - **Settings:** `0.4 mm` nozzle, **`0.16 mm` layer height** (preferred for smooth internal boundary layers; `0.20 mm` supported), **4 perimeters (`1.68 mm`)**, 20% gyroid infill, calibrated flow rate (no internal blobs).
2. **Hardware BOM:**
   - `1×` 4020 24 V Radial Blower (`28 × 19 mm` outlet, 3 mounting ears)
   - `2×` M3×10 mm socket head screws (Top Carriage Mount to carriage top)
   - `2×` M3×25 mm screws + `2×` M3 hex nuts (Top blower ears into captive nut tracks)
   - `1×` M3×28 mm screw + `1×` M3 hex nut (or zip-tie) through **`Duct3rdEarTab`** → **4020 3rd lower ear** → **`Top_Carriage_Mount`** lower slot (3-part mechanical lock)
3. **Assembly Check:** Seat the 4020 outlet firmly into the 3-sided U-collar against the flat `Top_Carriage_Mount` plate (`X = 35.8 mm`), lock the 3rd ear bolt, and verify `~2.9 mm` nozzle-to-duct clearance above the print bed before homing.

---

## Documentation Index (SEPM)

- **[01 — System Requirements Specification (SRS)](docs/01_SRS_Requirements.md):** Functional, aerodynamic, thermal, mechanical, keep-out, and DfAM requirements (`REQ-*`).
- **[02 — System Design Document (SDD)](docs/02_SDD_System_Design.md):** 4-stage fold geometry, area progression, SolidCraft feature architecture, and CFD research basis.
- **[03 — Verification & Validation Report (VVP)](docs/03_VVP_Verification_and_Validation.md):** Complete requirement traceability matrix, CFD exit velocity probe tables, FEM results, and physical Shuriken test protocol.
- **[04 — Project Management Plan & Build Guide (PMP)](docs/04_PMP_Project_Log_and_Build_Guide.md):** V1→V2 change log, risk register, future vane roadmap, BOM, and slicing/assembly instructions.
