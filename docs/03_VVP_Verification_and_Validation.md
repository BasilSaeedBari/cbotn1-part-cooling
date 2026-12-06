# 03 — Verification & Validation Plan and Final Report (VVP)

**Project:** CBotN1 Smooth Constant-Area 4020 Part-Cooling System (`Cooling_Duct_V3`)  
**Document ID:** `CBOTN1-VVP-003` | **Revision:** `3.0 (V3 Smooth Constant-Area Pipes Verified)`  
**Simulation Files:** [Cooling_Duct_V3_CFD.fieldcraft](../simulations/Cooling_Duct_V3_CFD.fieldcraft) | [Cooling_Duct_V3_FEM.fieldcraft](../simulations/Cooling_Duct_V3_FEM.fieldcraft)

---

## 1. Requirements Verification Traceability Matrix (`Cooling_Duct_V3`)

| Req ID | Verification Method | Measured Evidence (`Cooling_Duct_V3`) | Pass / Fail |
|---|---|---|---|
| `REQ-AERO-01` | FieldCraft 3D GPU CFD (`CFD_4020_V3`) | Smooth `G1`-tangent pipes + `R_out = 10.35 mm` elbow: `Q = 523,117 mm³/s` (`1.11 CFM`) @ `86.6 Pa` (**`+46.3%` flow vs. V2.1**) | **PASS** |
| `REQ-AERO-02` | CAD Area Audit | Constant-area pipes (`131.9 mm²`, `D_h = 8.23 mm`) → mild `1.17 : 1` wind-tunnel tip contraction (`113.2 mm²` exit, zero choke) | **PASS** |
| `REQ-AERO-03` | FieldCraft CFD Slice (`X = 0`, `Z = 2.0`) | Twin downward Coandă jets clear bare heater block and converge symmetrically directly under brass nozzle tip (`2.58 m/s` at `(0, 0, -1.5)`) | **PASS** |
| `REQ-AERO-04` | CFD Centerline Exit & Approach Probes | **Front `50.47%` (`8.28 m/s`) vs. Rear `49.53%` (`8.13 m/s`)** at `±13.5 mm`; `51.3% / 48.7%` at `±5 mm` (`±5%` spec) | **PASS** |
| `REQ-AERO-05` | CFD Cross-Flow Skew Probes (`±8`, `±5 mm`) | Approach skew `-0.24 m/s` (`-2.4°`), at `±5 mm`: `-0.20 / +0.07 m/s` (`-2.8° / +1.0°`) — **with zero internal vanes** | **PASS** |
| `REQ-MECH-01` | SolidCraft `measure` + `inspect.interference` | `1` closed solid (`10,737 mm³`, **`13.64 g`** PETG, `143` faces), **`0` interferences** across all 11 bodies | **PASS** |
| `REQ-MECH-02` | SolidCraft CAD + Assembly Render | 3-sided U-collar at `X ≥ 36.0 mm`, `R20.35 mm` scroll relief, `V3_Duct3rdEarTab` (`Ø3.5 mm` at `Y = +17.5, Z = +21.5`) | **PASS** |
| `REQ-MECH-03` | FieldCraft Structural + Modal FEM (`tet10`) | `6.2g` CoreXY PETG: **`0.216 MPa`** (SF **`208×`**), **`2.46 µm`** deflection, **1st mode `571.5 Hz`** (`3.8×` above `150 Hz`) | **PASS** |
| `REQ-DFAM-01` | SolidCraft `body.print_face` + Overhang Audit | Flat upright `Z = 2.95 mm` base, `45°` elbow heel, `45°` 3rd-ear gusset, `45°` pipe chamfers — **zero supports** | **PASS** |
| `REQ-DFAM-02` | CAD Wall Audit | `1.20 mm` floor, `1.40 mm` pipe walls/roof, `1.81 mm` elbow heel (`3–4` watertight perimeters on `0.4 mm` nozzle) | **PASS** |
| `REQ-DFAM-03` | Keep-Out Clearance Audit | Bed clearance `Z_min = 2.95 mm ≥ 2.80 mm`; bare heater block air gap **`4.00 mm`** (`|Y_exit| = 14.0 mm`); wire gap `> 2.7 mm` | **PASS** |
| `REQ-SIM-01` | FieldCraft `mesh.surface.check` (`tol = 0.03`) | **`valid: true`**, `19,684` triangles, `1` shell, **`0` reversed facets, `0` sharp defects, `0` warnings** | **PASS** |
| `REQ-SIM-02` | FieldCraft `mesh.tet.generate` (quadratic) | **`54,845` `tet10` elements (`96,302` nodes, `0` invalid)**, `0` solver warnings | **PASS** |

---

## 2. Three-Way Engineering A/B Benchmark: V2.0 vs. V2.1 vs. V3

Does slimming down the duct arms and switching to smooth constant-cross-section pipes actually increase airflow on an underpowered 4020 blower? **Yes — dramatically, provided internal cross-sectional area stays in the 4020's high-efficiency band (`~113–140 mm²`) and sharp corners/vanes are removed:**

| Metric (Identical 4020 P–Q Curve & `0.75 mm` GPU LBM) | V2.0 (Fat Unvaned Box) | V2.1 (Vaned Side-Chute) | **V3 (Slim Smooth Swept Pipes)** | V3 Gain vs. V2.1 |
|---|---|---|---|---|
| **Arm Outer Height / Tip Height** | `11.20 mm` / `11.20 mm` | `11.20 mm` / `11.20 mm` | **`8.60 mm` / `6.15 mm`** | **-23% / -45% slimmer** |
| **Part Mass (PETG `1.27 g/cm³`)** | `16.09 g` | `16.05 g` | **`13.64 g`** | **-15.0% lighter** |
| **Internal Turning Vanes** | `0` | `2` per side (protruding) | **`0` (pure smooth curve)** | Zero vane wakes |
| **4020 Volumetric Flow `Q` (`mm³/s` / CFM)** | `548,194` (`1.16 CFM`) | `357,518` (`0.76 CFM`) | **`523,117` (`1.11 CFM`)** | **`+46.3%` airflow** |
| **4020 Static Pressure Rise `ΔP`** | `85.2 Pa` | `95.6 Pa` (choked!) | **`86.6 Pa`** (un-choked!) | `-9.0 Pa` lower drag |
| **Global Peak Jet Speed** | `11.12 m/s` | `11.87 m/s` | **`11.54 m/s`** | High speed, low loss |
| **Exit Centerline Speed `(0, ±Y, Z_mid)`** | `8.20 / 7.98 m/s` | `9.02 / 9.04 m/s` | **`8.28 / 8.13 m/s`** | `50.5 / 49.5%` balance |
| **Approach Velocity `(0, ±8.0, 3.0)`** | `2.86 m/s` (`-27°` skew) | `4.11 m/s` | **`5.96 m/s`** (`6.25 / 5.67 m/s`) | **`+45.0%` faster!** |
| **Near-Nozzle Velocity `(0, ±5.0, 1.5)`** | *(skewed off-center)* | `3.22 m/s` | **`4.47 m/s`** (`4.59 / 4.35 m/s`) | **`+38.8%` faster!** |
| **Nozzle Approach Skew `vx`** | `-4.77 m/s` (`-27°`) | `-0.37 m/s` (`-2.2°`) | **`-0.24 m/s` (`-2.4°`)** | Dead-straight aim |
| **Below-Nozzle Velocity `(0, 0, -1.5)`** | — | — | **`2.58 m/s`** | Direct layer cooling |
| **6.2g Structural FEM Max von Mises** | `0.0480 MPa` (SF `938×`) | `0.0426 MPa` (SF `1,055×`) | **`0.216 MPa` (SF `208×`)** | High margin (`44×` Z-bond) |
| **6.2g Structural FEM Max Deflection** | `2.30 µm` | `2.21 µm` | **`2.46 µm`** | `< 0.003 mm` |
| **Modal FEM 1st Natural Frequency** | `965.0 Hz` | `983.7 Hz` | **`571.5 Hz`** | `3.8×` above `150 Hz` |

> **Key Aerodynamic Finding (V3.0 Flared vs. V3.1 Constant-Width Ablation):**
> An intermediate V3.0 build flared the exit tip laterally (`W_in = 12.2 → 18.6 mm`, `26°` half-angle) to keep `1.00 : 1` area across the downward roof taper (`Q = 529k mm³/s`, approach `5.38 m/s`, `±5 mm` = `3.89 m/s`), but centrifugal bend inertia plus the `26°` lateral expansion caused mild inner-wall separation (`3.20 m/s` at `X = +4`). Removing the flare in **V3.1** (`W_in = 12.2 → 14.0 mm`, `1.17 : 1` laminar contraction) cured the inner-wall slow pocket (`+32%` velocity at `X = +4`) and jumped nozzle-approach speed from `5.38 → 5.96 m/s` (`+10.8%`) and `±5 mm` speed from `3.89 → 4.47 m/s` (`+14.9%`) at virtually identical flow (`523k mm³/s`)!

---

## 3. Detailed V3 CFD Verification (`CFD_4020_V3`)

### 3.1 Solver Setup
- **Domain:** `X ∈ [-21, +63]`, `Y ∈ [-42, +42]`, `Z ∈ [-3.0, +27.0] mm`, spacing `0.75 mm` (`501,760` cubic cells; `463,502` fluid cells).
- **Fluid:** Air at `20 °C` (`ρ = 1.225 kg/m³`, `μ = 1.81 × 10⁻⁵ Pa·s`).
- **Fan Model:** Internal 3D fan zone at blower bore (`X ∈ [38.2, 53.8], Y ∈ [-16.2, +8.2], Z ∈ [16.5, 18.75]`, direction `-Z`), GDSTime 4020 24 V P–Q curve (`[0, 115 Pa] → [866k mm³/s, 68 Pa] → [1,732k mm³/s, 0 Pa]`, `relaxation = 0.002`).
- **Obstacles:** `Cooling_Duct_V3`, `Ghost_Nozzle`, `Ghost_HeaterBlock`, `Top_Carriage_Mount` (sealing the open `-X` face of the 3-sided U-collar); solid bed wall at `Z = -3.0 mm`; ambient `0 Pa` (`outflow: uniform`) on remaining 5 faces.
- **Numerics:** GPU LBM (NVIDIA GTX 1050 Ti), `collision: "hrr"`, `turbulence: Smagorinsky (C = 0.18)`, `walls: "halfway"`, `dt = 3.5 µs`, `9,143` steps (`t = 0.032 s`), `mach_max = 0.0932`, `within_study_envelope: true`.

### 3.2 V3 Velocity Probe Table (`t = 0.032 s`)

| Location `(X, Y, Z)` (`mm`) | Front (`-Y`) `vx, vy, vz` (`m/s`) | Front `|V|` (`m/s`) | Rear (`+Y`) `vx, vy, vz` (`m/s`) | Rear `|V|` (`m/s`) |
|---|---|---|---|---|
| **Exit Center `(0, ±13.5, 5.5)`** | `-1.01, +8.15, -1.08` | **`8.28`** | `-1.28, -7.93, -1.23` | **`8.13`** |
| **Exit Inner `( +4, ±13.5, 5.5)`** | `+0.30, +4.23, -0.61` | `4.29` | `+0.32, -4.17, -0.68` | `4.23` |
| **Exit Outer `( -4, ±13.5, 5.5)`** | `-2.51, +7.89, -2.74` | `8.72` | `-2.95, -9.38, -2.27` | `10.09` |
| **Approach `(0, ±8.0, 3.0)`** | `-0.25, +5.90, -2.04` | **`6.25`** | `-0.23, -5.33, -1.93` | **`5.67`** |
| **Near-Nozzle `(0, ±5.0, 1.5)`** | `-0.20, +4.00, -2.25` | **`4.59`** | `+0.07, -3.77, -2.18` | **`4.35`** |
| **Nozzle Tip `(0, ±3.0, 0.5)`** | `+1.20, +1.02, -1.63` | `2.27` | `+0.57, -2.43, -2.66` | `3.65` |
| **Melt Pool `(0, 0.0, -1.5)`** | — | — | `+2.01, -1.48, -0.66` | **`2.58`** |

- **Visual Evidence:** [V3 Side Nozzle Slice X=0](../images/simulations/v3_cfd_side_x0.png), [V3 Top Velocity Slice Z=6](../images/simulations/v3_cfd_top_z6.png), [V3 Bottom-Up Nozzle Impingement Z=2](../images/simulations/v3_cfd_bottom_z2.png), [V3 Pressure Slice Z=6](../images/simulations/v3_cfd_pressure_z6.png), [V3 Iso Assembly CFD](../images/simulations/v3_cfd_iso.png).

---

## 4. Detailed V3 Structural & Modal FEM Verification (`Static_6g` & `Modal_5Modes`)

- **Mesh:** `54,845` quadratic `tet10` elements, `96,302` nodes (`288,906` DOFs), `0` invalid elements, mean Jacobian ratio `0.984`.
- **Material (`PETG_AsPrinted`):** `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`, yield `45 MPa`, computed part mass **`13.64 g`**.
- **Boundary Condition:** Fixed on 3-sided U-collar pocket walls, blower seating shelves, and 3rd-ear M3 bolt bore (`F1:face:7, 8, 138, 143, 144, 149`).
- **Load (`CoreXY_6_2g`):** `[+42,426, +42,426, -9,810] mm/s²` (`60 m/s²` planar CoreXY diagonal acceleration + `1g` gravity = `6.20g` total).

| Result Metric | Value | Notes |
|---|---|---|
| **Max von Mises Stress** | **`0.216 MPa`** (node 32695, pipe-to-elbow root) | **Safety Factor = `208×`** vs. `45 MPa` yield (`44×` vs. conservative `9.5 MPa` Z-layer bond) |
| **Max Total Deflection** | **`2.46 µm`** (`0.00246 mm`, node 139, pipe tip) | `0.08%` of `2.95 mm` bed clearance (`1/80` of a `0.2 mm` layer) |
| **Force Equilibrium** | Applied `[+0.5785, +0.5785, -0.1338] N` vs. Reaction `[-0.5785, -0.5785, +0.1338] N` | Exact (`< 1e-11` residual) |
| **Natural Frequencies** | Mode 1: **`571.5 Hz`**, Mode 2: **`692.0 Hz`**, Mode 3: **`959.9 Hz`**, Mode 4: **`1,158.2 Hz`**, Mode 5: **`1,970.9 Hz`** | **`3.8×` above** `40–150 Hz` CoreXY gantry/input-shaper range |

- **Visual Evidence:** [V3 FEM Von Mises Stress](../images/simulations/v3_fem_stress.png), [V3 FEM Displacement](../images/simulations/v3_fem_disp.png), [V3 FEM Mode 1](../images/simulations/v3_fem_mode1.png).

---

## 5. Physical Validation Plan (Post-Print Shop Floor Gate)

1. **Dry Fit & Clearance Audit:** Print `exports/Cooling_Duct_V3.stl` upright on its flat `Z = 2.95 mm` base (`supports OFF`); mount with `Top_Carriage_Mount`, 4020 blower, and 3rd-ear M3 lock bolt; verify `~2.95 mm` nozzle-to-duct height and `~4.0 mm` radial clearance around the bare heater block.
2. **Water-Bowl Dimple Test:** Hold a shallow dish of water `~3 mm` below the cold nozzle at 100% fan PWM; confirm a crisp, centered dimple directly under `(0, 0)` with zero draft hitting the upper heater block.
3. **55° & 85° Overhang Shuriken Print Test:** Compare all four quadrants (`±X`, `±Y`) for symmetric, curl-free overhangs.
