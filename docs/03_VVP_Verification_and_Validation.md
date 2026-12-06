# 03 — Verification & Validation Plan and Final Report (VVP)

**Project:** CBotN1 Balanced Dual-Opposed 4020 Part-Cooling System (`Cooling_Duct_V2`)  
**Document ID:** `CBOTN1-VVP-002` | **Revision:** `2.1 (Curved Closer Fangs + Internal Turning Vanes Verified)`  
**Simulation Files:** [Cooling_Duct_V2_CFD.fieldcraft](../simulations/Cooling_Duct_V2_CFD.fieldcraft) | [Cooling_Duct_V2_FEM.fieldcraft](../simulations/Cooling_Duct_V2_FEM.fieldcraft)

---

## 1. Requirements Verification Traceability Matrix

| Req ID | Verification Method | Measured Evidence (Final Fin-Free V2) | Pass / Fail |
|---|---|---|---|
| `REQ-AERO-01` | FieldCraft 3D CFD (`CFD_4020_Steady`) | Elbow static pressure: `84.8 Pa → 84.6 Pa` (`0.2 Pa` turn loss); smooth attached streamlines around `R13.3 / R14.0` bend | **PASS** |
| `REQ-AERO-02` | CAD Area Audit | Strictly monotonic: `391.8 → 203.4 → 167.8 → 151.2 mm²` (`38.6%` of bore, `2.59 : 1` contraction) | **PASS** |
| `REQ-AERO-03` | CAD Ray Check + CFD Slice (`X = 0`) | Centerline ray hits `(0, 0, -1.48 mm)`; upper inner ray clears heater block (`Z = 4.92 < 5.0 mm`); CFD jets converge cleanly under nozzle | **PASS** |
| `REQ-AERO-04` | CFD 5-Point Exit Probes (`Y = ±15.2`) | **Front `50.2%` (`8.74 m/s` `|vy|`) vs. Rear `49.8%` (`8.67 m/s` `|vy|`)** (`±0.2%` vs. `±5%` spec!) | **PASS** |
| `REQ-AERO-05` | CFD 5-Point Exit Probes (`X = -6..+6`) | Front `8.20–9.06 m/s` (`±4.9%`), Rear `7.98–9.14 m/s` (`±6.7%`) | **PASS** |
| `REQ-MECH-01` | SolidCraft `measure` + `inspect.interference` | `1` closed solid (`12,658 mm³`, `158` faces), **`0` interferences** across all 11 bodies | **PASS** |
| `REQ-MECH-02` | SolidCraft CAD + Assembly Render | 3-sided U-collar flush at `X ≥ 36.0 mm`, `R20.35 mm` scroll relief, `Duct3rdEarTab` (`Ø3.5 mm` at `Y = +17.5, Z = +21.5`) | **PASS** |
| `REQ-MECH-03` | FieldCraft Structural + Modal FEM | `6.2g` PETG: **`0.0480 MPa`** (SF **`938×`**), **`2.30 µm`** deflection, **1st mode `965.0 Hz`** | **PASS** |
| `REQ-DFAM-01` | SolidCraft `body.print_face` + STL export | Continuous flat `+X = +57.55 mm` bed face, `≤ 45°` outer/arm slopes, zero supports required | **PASS** |
| `REQ-DFAM-02` | CAD Wall Audit | `≥ 1.68 mm` (`4 × 0.42 mm` perimeters) on all walls & internal splitter | **PASS** |
| `REQ-DFAM-03` | Keep-Out Clearance Audit | `Z_min = 2.92 mm ≥ 2.80 mm`; radial heater block gap `≥ 4.92 mm ≥ 4.50 mm` | **PASS** |
| `REQ-SIM-01` | FieldCraft `mesh.surface.check` | **`valid: true`**, `36,466` triangles, `1` shell, **`0` self-intersections, `0` reversed facets, `0` warnings** | **PASS** |
| `REQ-SIM-02` | FieldCraft `mesh.tet.generate` + `check_model` | **`39,170` tet4 elements (`0` invalid)**, `check_model`: `0` errors, `0` warnings | **PASS** |

---

## 2. Detailed 3D CFD Verification Results (`CFD_4020_Steady`)

### 2.1 Solver Setup
- **Domain:** `X ∈ [-24, +60]`, `Y ∈ [-36, +36]`, `Z ∈ [-1.5, +27.0] mm`, spacing `0.75 mm` (`408,576` cubic cells).
- **Fluid:** Air at `25 °C` (`ρ = 1.184 kg/m³`, `μ = 1.85 × 10⁻⁵ Pa·s`).
- **Fan Model:** Internal 3D fan zone at blower bore (`X ∈ [38.2, 53.8], Y ∈ [-16.2, +8.2], Z ∈ [16.5, 18.75]`, direction `-Z`) following the GDSTime 4020 24 V P–Q curve (`[0, 115 Pa] → [1.83 CFM, 68 Pa] → [3.67 CFM, 0 Pa]`).
- **Boundaries:** Ambient room pressure (`0 Pa`, `outflow: uniform`) on `±X, ±Y, +Z`; solid print-bed wall at `Z = -1.5 mm`; solid obstacles `Cooling_Duct_V2`, `Ghost_Nozzle`, `Ghost_HeaterBlock`.
- **Numerics:** GPU LBM (NVIDIA GTX 1050 Ti), `collision: "hrr"`, `turbulence: Smagorinsky (C = 0.18)`, `dt = 3.5 µs`, `9,143` steps (`0.032 s`), `max_mach = 0.092`, mass conservation error `0.030%`.

### 2.2 Operating Point & Exit Velocity Probe Table (`t = 0.028 s`, `Y = ±15.2, Z = 6.1 mm`)

- **4020 Blower Operating Point:** `Q = 548,194 mm³/s` (`1.16 CFM`), static pressure rise `ΔP = 85.2 Pa` (`measured_pressure_rise = 84.9 Pa`), global peak jet velocity **`11.12 m/s`**.

| Slot `X` (`mm`) | Front Exit `vx, vy, vz` (`m/s`) | Front `|V|` (`m/s`) | Rear Exit `vx, vy, vz` (`m/s`) | Rear `|V|` (`m/s`) |
|---|---|---|---|---|
| `-6.0` | `-3.35, +9.06, -2.59` | `10.00` | `-3.65, -9.17, -2.97` | `10.30` |
| `-3.0` | `-4.60, +8.77, -3.31` | `10.44` | `-4.40, -8.67, -3.41` | `10.30` |
| `0.0` | `-5.09, +8.20, -3.66` | `10.32` | `-4.44, -7.98, -3.57` | `9.80` |
| `+3.0` | `-5.08, +9.00, -3.41` | `10.88` | `-4.41, -8.86, -3.29` | `10.43` |
| `+6.0` | `-3.07, +8.65, -3.80` | `9.93` | `-2.68, -8.69, -3.93` | `9.90` |
| **5-Point Mean** | **`-4.24, +8.74, -3.35`** | **`10.31 m/s`** | **`-3.92, -8.67, -3.43`** | **`10.15 m/s`** |

- **Mid-Path Convergence Check (`(0, ±8.0, 3.0)`):** Front `(+2.41, -1.45) m/s` (`31.0°` downward) vs. Rear `(-2.49, -1.49) m/s` (`30.9°` downward) — symmetric to `0.1°`.
- **Visual Evidence:** [Nozzle Convergence](../images/simulations/cfd_v2_nozzle_convergence.png), [Top Streamlines](../images/simulations/cfd_v2_top_streamlines.png), [Isometric Streamlines](../images/simulations/cfd_v2_iso_streamlines.png), [Elbow Section](../images/simulations/cfd_v2_elbow_section.png).

---

## 2.5 V2.0 vs. V2.1 Engineering A/B Trade-Off (Closer Curved Fangs + Internal Turning Vanes)

Following design review feedback suggesting moving exits closer to the nozzle and curving the fangs inward (horseshoe/lobster-claw style), a physics & thermal trade-off analysis was executed before modifying the CAD:

- **Closer Standoff:** Free-jet decay in V2.0 dropped speed from `10.2 m/s` at `15.6 mm` down to `2.86 m/s` halfway to the nozzle (`8 mm`). Moving closer improves melt-pool velocity, **but** CBotN1's bare `20 × 20 × 10 mm` heater block (`Z = 5..15 mm`) enforces a hard thermal floor in PETG (`≥ 4.4–4.5 mm` air gap). V2.1 pulls the exit mouths inward to **`|Y| = 15.0 mm`** (`27.0°` pitch, `Z_bot = 2.95 mm`, `Z_hit = -1.32 mm`), gaining closeness while keeping safe PETG thermal clearance. *(Note: Pulling to `10–11 mm` like ABS/silicone-sock ducts is only thermally safe with a silicone sock and/or ABS/ASA).*
- **Curving Fangs + Curved Internal Turning Vanes:** V2.0's straight headers produced `-4.77 m/s` (`-27°`) `-X` cross-flow skew. V2.1 curves both tapered fangs inward (`|Y_outer|: 24.3 → 21.8 mm`, nose cap `14.8..18.8 mm`) and adds **2 curved `1.05 mm` internal turning vanes per nozzle** (`V2_FrontTurningVanes`, `V2_RearTurningVanes`, `+8°` counter-skew at exit).

| Metric (Same 4020 P–Q Curve & 0.75 mm Grid) | V2.0 (Unvaned, `15.6 mm`) | **V2.1 (Curved `15.0 mm` + Vanes)** | Delta |
|---|---|---|---|
| **Peak Jet Speed** | `11.12 m/s` | **`11.87 m/s`** | **+6.8%** |
| **Exit Centerline Speed `(0, ±Y, 6.1)`** | `8.20 / 7.98 m/s` | **`9.02 / 9.04 m/s`** | **+11.6%** |
| **Exit Cross-Flow Skew `vx` at `X = 0`** | `-4.77 m/s` (`-27°`) | **`-0.37 m/s` (`-2.2°`)** | **-92% skew** |
| **Jet Speed at `(0, ±8.0, 3.0)` (Nozzle Approach)** | `2.86 m/s` | **`4.11 m/s`** | **+44% faster!** |
| **Jet Speed at `(0, ±5.0, 1.5)` (5 mm from Tip)** | *(skewed off-center)* | **`3.22 m/s` (`vx = ±0.014 m/s`, `0.2°`!)** | **Dead-center!** |
| **Front / Rear Symmetry at `X = 0`** | `50.7% / 49.3%` | **`49.94% / 50.06%`** | **0.06% balance** |
| **6.2g FEM Max von Mises / Deflection / Mode 1** | `0.0480 MPa` / `2.30 µm` / `965.0 Hz` | **`0.0426 MPa` (SF `1,055×`) / `2.21 µm` / `983.7 Hz`** | **Stronger & stiffer** |

---

## 3. Detailed Structural & Modal FEM Verification (`Static_6g` & `Modal_5Modes`)

- **Mesh:** `39,170` tet4 elements, `10,736` nodes, `0` invalid elements, mean radius ratio `0.703`, mean scaled Jacobian `0.523`.
- **Material (`PETG`):** `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`, yield `45 MPa`, computed part mass **`16.09 g`**.
- **Boundary Condition:** Fixed on 3-sided U-collar pocket walls and `Z = 18.0` stop ledges (`F1:face:4, 5, 151, 152, 156`).
- **Load (`Dynamic6g`):** `[-35,000, -35,000, -35,000] mm/s²` (`6.18g` diagonal worst-case deceleration).

| Result Metric | Value | Notes |
|---|---|---|
| **Max von Mises Stress** | **`0.0480 MPa`** (node 1428, arm-to-elbow root) | **Safety Factor = `938×`** vs. `45 MPa` PETG yield |
| **Max Total Deflection** | **`2.30 µm`** (`0.00230 mm`, node 47, rear nozzle tip) | Negligible — `0.08%` of `2.92 mm` bed clearance |
| **Force Equilibrium** | Applied `[-0.5633, -0.5633, -0.5633] N` vs. Reaction `[+0.5633, +0.5633, +0.5633] N` | Exact (`< 1e-12` residual) |
| **Natural Frequencies** | Mode 1: **`965.0 Hz`**, Mode 2: **`999.5 Hz`**, Mode 3: **`1,142.9 Hz`**, Mode 4: **`1,246.6 Hz`** | Completely decoupled from `40–150 Hz` gantry vibration |

- **Visual Evidence:** [Von Mises Stress Contour](../images/simulations/fem_v2_von_mises.png), [Displacement Contour](../images/simulations/fem_v2_displacement.png).

---

## 4. Physical Validation Plan (Post-Print Shop Floor Gate)

1. **Dry Fit & Clearance Audit:** Bolt `Top_Carriage_Mount` + 4020 Blower + `Cooling_Duct_V2` with the 3rd-ear M3 lock bolt; verify `~2.9 mm` nozzle-to-duct height with a feeler gauge, `≥ 4.5 mm` air gap around the bare heater block, and clear routing of the red heater wire bundle.
2. **Water-Bowl Dimple Test:** Hold a shallow dish of water `~3 mm` below the cold nozzle at 100% fan PWM; confirm a tight, centered dimple directly under `(0, 0)` with no hot-end draft above the nozzle cone.
3. **55° & 85° Overhang Shuriken Print Test:** Slice with identical speed/acceleration settings and inspect all four quadrants (`±X`, `±Y`) for symmetric, curl-free overhangs.
4. **Optional V2.1 Enhancement (Internal Straightening Vanes):** If the water-bowl test or `-X` quadrant overhang shows slight leftward bias from the `-4.1 m/s` `-X` header cross-flow, add the 2 curved `1.26 mm` internal straightening vanes per nozzle throat and re-run `Cooling_Duct_V2_CFD.fieldcraft`.
