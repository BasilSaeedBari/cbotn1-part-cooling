# 01 — System Requirements Specification (SRS)

**Project:** CBotN1 Zero-Support `≤ 11°` 4020 Part-Cooling System (`Cooling_Duct_V6_2`, `Mount_CarriageBracket_V6_2`, `Mount_BlowerDeck_V6_2`, `Blower_4020_V6_2`)  
**Document ID:** `CBOTN1-SRS-006` | **Revision:** `6.2-VERIFIED (Zero-Support DfAM + Per-Segment ≤ 11° Convergence + KO-10a/b/c..KO-12 + 2.80 CFM & 240 °C Brass/Al CHT Verified)`  
**Coordinate System:** Origin `(0, 0, 0)` = Brass Nozzle Tip | `+X` = Blower Side | `+Y` = Rear | `+Z` = Up | Units: `mm`, `°`, `g`

---

## 1. Purpose & Scope

This specification defines the aerodynamic, geometric, mechanical, thermal, DfAM (Design for Additive Manufacturing), and simulation requirements for the **V2 part-cooling duct** (`Cooling_Duct_V2`) on the CBotN1 3D printer. V2 replaces V1 to resolve three critical failure modes discovered in engineering review and FieldCraft CFD validation:

1. **90° Plenum Slam:** V1 forced vertical `-Z` blower exhaust into a shallow flat-bottomed plenum box, inducing separation and static pressure loss.
2. **Misaligned Exit Tangents:** V1 tilted only the exit face without aligning the upstream flow channel, causing streamlines to miss the molten filament deposition zone.
3. **Self-Intersecting NURBS:** V1 twisted a multi-station loft `90°` + `26°` simultaneously, producing self-intersecting surface triangles rejected by FieldCraft's CFD mesher.

---

## 2. Interface Datums & Fixed Hardware Envelopes

### 2.1 Verified 4020 Radial Blower (`Blower_4020_Parametric`, Calibrated via `images/reference/Fan_V2/`)

| Parameter | Nominal Value | Coordinate Envelope / Notes |
|---|---|---|
| Housing width (`Y`) | `40.0 mm` | `Y ∈ [-18.0, +22.0]`, centered at `fan_center_y = +2.0 mm` |
| Housing height (`Z`) | `40.0 mm` | `Z ∈ [+18.0, +58.0]`, outlet bottom at `fan_outlet_z = 18.0 mm` |
| Housing thickness (`X`) | `19.0 mm` | `X ∈ [+36.5, +55.5]`, `0.70 mm` clearance to mount plate `X = 35.8 mm` |
| Scroll outer cylinder | `R = 20.0 mm` | Centered at `(Y = +2.0, Z = +38.0)`, axis along `X` |
| **Outlet outer box** | **`28.0 × 19.0 mm`** | `Y ∈ [-18.0, +10.0]` (center `Y = -4.0`), `X ∈ [+36.5, +55.5]` |
| **Outlet internal bore** | **`24.8 × 15.8 mm`** | `Y ∈ [-16.4, +8.4]`, `X ∈ [+38.1, +53.9]` (**`391.8 mm²`** area, `1.6 mm` wall) |
| Circular intake (`+X`) | `Ø27.0 mm` | Must remain 100% unobstructed |
| Top mounting ears (`×2`) | `Ø3.3 mm` | `Y = -15.0` & `+19.0 mm`, `Z = +54.0 mm` (`34.0 mm` pitch) |
| **3rd lower ear (`×1`)** | **`Ø3.3 mm`** | **`Y = +17.5 mm, Z = +21.5 mm`**, spans `X ∈ [36.5, 55.5]` |
| Blower P–Q Curve (24 V, V5+ Cap) | **`≤ 2.80 CFM`** (`1,321,454 mm³/s`) | **Mandatory V5+ V&V CFD ceiling (`REQ-SIM-03`)** matching the actual installed CBotN1 4020 blower (`~22 g` mass); earlier V2–V3.2 benchmarks used the `3.67 CFM` / `115 Pa` GDSTime reference curve |

### 2.1b V5 Sideways (`90°`-Rotated) 4020 Blower & Mount Envelope (`Blower_4020_V5` & `Top_Carriage_Mount_V5`)

To satisfy both newly identified mechanical keep-outs (`KO-10` and `KO-11`) while eliminating the 90° downward plenum slam, V5 rotates the exact physical 4020 blower rigidly (proper `det = +1` rotation) so its slim `19.0 mm` thickness runs along `Y` and its `28.0 × 19.0 mm` outlet blows horizontally along **`-X`** toward the hotend:

| Component / Feature | Envelope (`mm`) | Notes |
|---|---|---|
| `Blower_4020_V5` housing | `X ∈ [49.75, 90.0]`, `Y ∈ [-6.30, +12.70]`, `Z ∈ [6.25, 47.75]` | `40 × 40 mm` scroll in `XZ`, `19.0 mm` thick in `Y`, `Ø27 mm` intake 100% open on `+Y = +12.70` |
| `Blower_4020_V5` outlet bore | `X = 50.0`, `Y ∈ [-4.70, +11.10]`, `Z ∈ [8.60, 33.40]` | `15.8 × 24.8 mm` (`391.8 mm²`), center `Y = +3.20 mm` |
| `Blower_4020_V5` 3× M3 ears | `(53.5, 42.5)`, `(86.0, 44.0)`, `(86.0, 10.0)` in `XZ` | `R = 3.75 mm`, `Ø3.3 mm` bores; highest point `Z = 47.75 ≤ 50.0 mm` |
| `Top_Carriage_Mount_V5` | `X ∈ [21.0, 90.5]`, `Y ∈ [-10.60, +14.00]`, `Z ∈ [5.50, 49.50]` | `15.46 g` PETG; `4.0 mm` `-Y` backing plate with flush M3 hex nut pockets, `4.5 mm` top L-beam, support-free on `-Y = -10.6` face |
| `Cooling_Duct_V5` | `X ∈ [-3.72, 57.75]`, `Y ∈ [-29.57, +29.53]` (`Y ∈ [-6.30, +15.15]` for `Z ≥ 21`), `Z ∈ [2.99, 46.75]` | `9.46 g` PETG (`7,449 mm³`), `3`-sided U-collar + `R = 4.25 mm` (`2.50 mm` uniform wall) front-top ear lock (`ECO-01`) |

### 2.2 Existing FEM-Verified `Top_Carriage_Mount` (Must Remain Compatible)

- **Bounding Box:** `X ∈ [21.0, 35.8]`, `Y ∈ [-22.0, +26.0]`, `Z ∈ [17.2, 63.5]` (`11.4 g`, PETG 5g FEM: `0.106 MPa`, SF `> 425×`, `5.3 µm` deflection, `1,044 Hz` 1st mode).
- **Hard Boundary:** `Cooling_Duct_V2` MUST remain strictly **`X > 35.80 mm`** for all **`Z ≥ 17.20 mm`**.

### 2.3 Hotend & Printer Keep-Out Zones (11 Mandatory Keep-Outs)

| Keep-Out ID | Component | Envelope (Relative to Nozzle Tip `(0, 0, 0)`) | Mandatory Clearance |
|---|---|---|---|
| `KO-01` | Brass Nozzle | `Z ∈ [0, 5.0]`, `R = 0.4..3.5 mm` | Duct bottom **`Z ≥ 2.80 mm`** |
| `KO-02` | Bare Heater Block | `X ∈ [-8.0, +12.0]`, `Y ∈ [-10.0, +10.0]`, `Z ∈ [5.0, 15.0]` | **`≥ 4.00–4.50 mm` radial air gap** (`X ∉ [-12.5, +16.5]` or `|Y| ≥ 14.0`) |
| `KO-03` | Heatsink | `X ∈ [-10.0, +10.0]`, `Y ∈ [-5.0, +5.0]`, `Z ∈ [20.0, 47.0]` | Zero contact |
| `KO-04` | 3010 Heatsink Fan | `X ∈ [-15.0, +15.0]`, `Y ∈ [+15.0, +25.0]`, `Z ∈ [20.0, 50.0]` | Rear arm `Z < 20.0 mm` |
| `KO-05` | Red Heater Wire Bundle | `(12, 6, 10) → (26.3, 15.9, 23.4)`, `R = 3.5 mm` | Rear arm clears cylinder |
| `KO-06` | Carriage Block | `X ∈ [-31.0, +31.0]`, `Y ∈ [-11.0, +19.0]`, `Z ∈ [21.0, 45.0]` | Arms `Z < 21.0 mm` |
| `KO-07/08` | Twin 8 mm Smooth Rods | `X = -23.0` & `+21.0`, `Z = 30.0`, `Ø8 mm` along `Y` | Clear (`Z < 21.0 mm`) |
| `KO-09` | GT2 Drive Belt | `X = -13.0`, `Z ∈ [19.0, 25.0]` along `Y` | Duct ends `X > -12.5 mm` |
| **`KO-10a`** | **Top-Deck Headroom (`Zone A` — NEW V6)** | **Strictly inside `Ghost_Carriage` footprint: `X ∈ [-31.0, +31.0 mm]`, `Y ∈ [-11.0, +19.0 mm]`** | Up to **`35–40 mm` above carriage top (`Z ≤ 80.0–85.0 mm`)** allowed (clear of heatsink/fan/filament path; see [Top-Deck 40 mm Envelope](../images/reference/envelopes/envelope_ko10a_top_deck_40mm.png)) |
| **`KO-10b`** | **Side Step-Out Ceiling (`Zone B` — NEW V6)** | **Up to `12.4 mm` outside carriage: `X ∈ (+31.0, +43.4 mm]`** | **ALL parts strictly `Z ≤ 50.0 mm`** (`≤ 5.0 mm` above carriage top `Z = 45.0 mm`; see [Stepped Ceiling Envelope](../images/reference/envelopes/envelope_ko10c_stepped_ceiling.png)) |
| **`KO-10c`** | **Far-Side Low Ceiling (`Zone C` — NEW V6)** | **Beyond `12.4 mm` outside carriage: `X > +43.4 mm`** | **ALL parts strictly `Z ≤ 36.5 mm`** (`≥ 8.5 mm` below carriage top `Z = 45.0 mm`; target `Z ≤ 36.0 mm` with `0.5 mm` margin; see [Stepped Ceiling Envelope](../images/reference/envelopes/envelope_ko10c_stepped_ceiling.png)) |
| **`KO-11`** | **`X`/`Y` Endstop Switch Corridor (V5+)** | **`Y < -11.0 mm` or `Y > +19.0 mm` for all `Z ≥ 21.0 mm`** | **ALL parts strictly inside `Y ∈ [-11.0, +19.0 mm]` for `Z ≥ 21.0 mm`** (duct may widen in `±Y` only below `Z = 21.0 mm`) |
| **`KO-12`** | **Bowden Pneumatic Fitting & PTFE Tube (NEW — V6)** | **`Ghost_PneumaticFitting`**: `Ø12 mm` fitting at `(0, 0, Z ∈ [45.0, 58.0 mm])` (`13 mm` above carriage top) + `Ø5 mm` PTFE stub `Z ∈ [58.0, 85.0 mm]` | Zero contact; rules out placing a `40 × 40 × 19 mm` blower strictly inside `Zone A` (`Y ∈ [-11, +19]`) without colliding with `KO-12` |

---

## 3. Formal Requirements Matrix

### 3.1 Aerodynamic Requirements (`REQ-AERO`)
- **`REQ-AERO-01` (Smooth Elbow Turn):** Eliminate the 90° flat-floor plenum slam using a smooth large-radius converging elbow (`R_out ≥ 12 mm`, `R_in ≥ 10 mm`) with no major recirculation pocket.
- **`REQ-AERO-02` (Monotonic Convergence):** Cross-sectional flow area shall decrease monotonically from blower bore (`392 mm²`) to dual exit nozzles (`140–190 mm²` combined, i.e., `36%–48%` of inlet area, `2.1–2.8 : 1` contraction) to maintain a favorable pressure gradient (`dP/ds < 0`).
- **`REQ-AERO-03` (Nozzle Tangent Aiming):** Both dual-opposed exits (Front `-Y`, Rear `+Y`) shall include a straight final throat (`6–10 mm` long) whose centerline and inner wall tangents converge at **`(0, 0, -1.0 to -1.5 mm)`** (`22°–28°` downward pitch) while keeping the upper jet core below the bare heater block (`Z < 5.0 mm` at `|Y| = 10.0 mm`).
- **`REQ-AERO-04` (Compensated `50% / 50% ± 3%` Exit Split Under Asymmetric Blower Discharge — UPGRADED V6.3):** Real 4020 centrifugal blowers discharge a **strongly asymmetric velocity profile** across the `24.8 mm` outlet width (concentrated along the outer scroll wall `~65–70%` vs. the inner cutwater tongue `~30–35%`). The duct MUST actively compensate for this upstream blower asymmetry (via asymmetric offset splitter blade, differential intake width / hydraulic resistance, and/or pressure-equalization geometry) so 3D CFD under the asymmetric blower model (`REQ-SIM-05`) confirms a **`50% / 50% (±3%)`** mass-flow split at the two nozzle exits.
- **`REQ-AERO-05` (Slot Velocity Uniformity):** Exit velocity across each nozzle slot shall avoid starved corners (`< ±10%` variation across the core slot width).
- **`REQ-AERO-06` (MANDATORY Per-Segment Laminar `≤ 11°` Convergence / `2.6×` Taper Rule):** Across **every single station-to-station segment** from blower outlet (`S0`) to nozzle exit (`S7`), the total included convergence angle in **both** height (`H`) and width (`W`) MUST strictly satisfy **`θ ≤ 11.0°`** (`|Δdim| / run ≤ 2 tan(5.5°) = 0.1925`, i.e., halving one dimension requires a run of **no less than `2.6×` the starting dimension**, see [11° Taper Rule](../images/reference/aero_rules/aero_rule_11deg_taper.jpg)). Abrupt step contractions and **any outward lateral/vertical flare (`Δdim > 0`)** are strictly prohibited to prevent boundary-layer separation and heater-block spill. Verified by explicit segment-by-segment angle audit in VVP prior to CFD.
- **`REQ-AERO-07` (Curved Multi-Segment Downward Angle Change & Zero Heater-Block Spill):** Final downward aiming toward `(0, 0, -1.0 mm)` shall turn **both** the inner roof and inner floor smoothly via a multi-segment or curved downward bend (`0° → 14° → 28°`, see [Curved Angle Change](../images/reference/aero_rules/aero_rule_curved_angle_change.png)) rather than ramping only the roof, keeping the entire jet strictly below `Z = 5.0 mm` at the bare heater-block edge (`|Y| = 10.0 mm`, side-wall airspeed `< 0.5 m/s`) so zero cooling air hits the heater block.
- **`REQ-AERO-08` (Nozzle-Perspective Ray-Derived Thin High-Pressure Exit Geometry — NEW V6.3):** Duct exit angle and aperture MUST be derived geometrically from the **nozzle tip `(0, 0, 0)` / melt-pool `(0, 0, -1.0..-1.5 mm)` perspective** using a tangent clearance ray passing cleanly below the heater-block lower corner (`|Y| = 10.0 mm, Z = 5.0 mm`; see [Nozzle-Perspective Ray Rule](../images/reference/aero_rules/aero_rule_nozzle_perspective_ray.png)), with a dedicated multi-segment curved downward throat (`≥ 6–8 mm` turning run aligned purely along `±Y` at `X = 0` to eliminate `-X` forward skew) so actual **airflow velocity vectors** dive strictly underneath the heater block and converge directly below the nozzle tip. Cross-sectional flow area shall be thinned (`H_exit ≈ 2.6–3.0 mm`, combined exit area `~48–56 mm²`, obeying `REQ-AERO-06` `≤ 11°` per segment) to increase nozzle static pressure and jet velocity while minimizing wasted air volume.

### 3.2 Mechanical & Structural Requirements (`REQ-MECH`)
- **`REQ-MECH-01` (Single Watertight Solid):** The entire duct shall be modeled as **one closed B-rep solid** with `0` interferences against `Top_Carriage_Mount`, `Blower_4020_Parametric`, and all 9 `Ghost_*` keep-outs.
- **`REQ-MECH-02` (3-Sided U-Collar & 3-Part Lock):** Provide a slip-fit 3-sided U-collar (`+0.25 mm`/side clearance, `7.0 mm` depth on `+X`/`-Y`, scroll-relieved on `+Y`) backed flush by `Top_Carriage_Mount`, plus `Duct3rdEarTab` (`Ø3.5 mm` hole at `Y = +17.5, Z = +21.5 mm`) locking Duct + Blower + Mount together.
- **`REQ-MECH-03` (Dynamic Rigidity):** Under `≥ 5g` worst-case dynamic acceleration in PETG (`E = 2,100 MPa`, yield `45 MPa`), structural FEM shall achieve Safety Factor `> 5×`, tip deflection `< 0.10 mm`, and 1st natural frequency `> 300 Hz` (well above stepper/input-shaper resonance bands).

### 3.3 Manufacturability / DfAM Requirements (`REQ-DFAM`)
- **`REQ-DFAM-01` (MANDATORY 100% Zero-Support Build — All Printable Parts):** **EVERY** printable part (both the carriage/blower mount and the cooling duct) MUST print **with ZERO supports (`supports OFF`)**. Each part shall have a large continuous flat bed-contact face tagged via `body.print_face`, external overhangs strictly `≤ 45°`, and internal duct ceilings self-supporting (`45°` gabled arches with `≤ 4.5 mm` flat crown bridge). Verified quantitatively with SolidCraft `inspect.overhang.report` (`45°`) prior to any CFD/FEM run.
- **`REQ-DFAM-02` (Watertight Wall Thickness):** Minimum wall thickness **`≥ 1.68 mm`** (`4 × 0.42 mm` perimeters on a `0.4 mm` nozzle) everywhere, including the internal splitter septum.
- **`REQ-DFAM-03` (Thermal Material Compatibility):** Printable in PETG, ABS, or ASA with `≥ 4.5 mm` air gap to the bare heater block.

### 3.4 Simulation & Mesh Quality Requirements (`REQ-SIM`)
- **`REQ-SIM-01` (CFD-Valid Surface):** Pass FieldCraft `mesh.surface.check` with **`valid: true`, `0` self-intersections, `0` open/non-manifold edges, `0` reversed facets**.
- **`REQ-SIM-02` (FEM-Valid Volume Mesh):** Mesh cleanly in FieldCraft `mesh.tet.generate` with **`0` invalid elements** and solve both linear static and modal frequency steps without warnings.
- **`REQ-SIM-03` (Mandatory `2.8 CFM` Max Blower Flow Ceiling — V&V Constraint):** All CFD verification runs (V5 onward, and any baseline re-comparisons) MUST cap the 4020 radial blower P–Q fan curve at a maximum free-delivery flow rate of **`2.80 CFM` (`1,321,454 mm³/s`)**, matching the actual 4020 blower installed on CBotN1. Higher-CFM curves (such as the legacy `3.67 CFM` GDSTime datasheet) are prohibited for V5+ pass/fail validation.
- **`REQ-SIM-04` (Mandatory Hotend Conjugate Heat Transfer — Brass Nozzle & Aluminum Heater Block):** Earlier legacy V2.0–V3.2 CFDs ran isothermally (treating `Ghost_Nozzle` and `Ghost_HeaterBlock` as rigid adiabatic walls and inferring heater-block cooling solely from airspeed). Starting with **V6.2**, all FieldCraft CFD verification runs MUST enable coupled thermal-fluid Conjugate Heat Transfer (`thermal` + `thermal.solids` in `model.fluid_domain.create`) with physically accurate hotend solid materials:
  - **`Ghost_Nozzle` — Brass (`CuZn37-R350`, FieldCraft cited library EN 1652 / CW508L):** `ρ = 8,440 kg/m³` (`8.44 × 10⁻⁹ t/mm³`), thermal conductivity `k = 120 W/(m·K)` (`120.0 mW/(mm·K)`), specific heat `c_p = 377 J/(kg·K)` (`3.77 × 10⁸ mJ/(t·K)`), `α = 20.2 × 10⁻⁶ K⁻¹`.
  - **`Ghost_HeaterBlock` — Aluminum (`Al 6061-T6`, machined hotend block):** `ρ = 2,700 kg/m³` (`2.70 × 10⁻⁹ t/mm³`), thermal conductivity `k = 167 W/(m·K)` (`167.0 mW/(mm·K)`), specific heat `c_p = 896 J/(kg·K)` (`8.96 × 10⁸ mJ/(t·K)`), `α = 23.4 × 10⁻⁶ K⁻¹` *(supplied explicitly because FieldCraft's built-in `AA6061-T6` library entry omits `k`/`c_p`)*.
  - **Working Fluid (`air`, FieldCraft cited library):** Temperature-dependent air properties (`T_amb = 20 °C` ambient intake), coupled to the heated `Al 6061-T6` block and `CuZn37` brass nozzle so convective heat loss, thermal plume interaction, and nozzle-tip cooling are resolved directly.
- **`REQ-SIM-05` (Asymmetric Centrifugal Blower Exhaust Profile Modeling — NEW V6.3):** All V6.3+ CFD simulations MUST model the real 4020 radial blower's **asymmetric scroll exhaust velocity/pressure distribution** across the `24.8 mm` outlet width (biased `~65–70%` toward the outer scroll wall vs. `~30–35%` on the inner cutwater side, using graded/split fan zones or a profiled inlet) rather than a uniform flat fan box, and MUST verify airflow **velocity vectors / streamlines** (not just temperature) to confirm `50% / 50% (±3%)` exit balance and zero airflow impingement on the heater block.
- **`REQ-SIM-06` (Mandatory Internal Cross-Section Views & Calibrated Color-Scale Legends — NEW V6.3):** Every V6.3+ CFD deliverable MUST include:
  1. **Internal Duct Cross-Section Flow Views** (see [Reference Cross-Section View](../images/reference/aero_rules/cfd_ref_cross_section_view.jpg)): sliced straight through the hollow internal duct passages (`X = 0` curved nozzle throats + horizontal mid-arm `Z` plane through the curved-scoop splitter and `90°` turns) so internal velocity profiles, flow splitting, boundary layers, exit jet direction, and heater-block clearance are all visible simultaneously.
  2. **Calibrated Color-Key Legend with Explicit Units:** Every CFD render PNG MUST display a clear, calibrated color scale bar showing exact numeric bounds, tick marks, physical quantity, and units (`m/s`, `Pa`, or `°C`) matching the exact FieldCraft `show_results` range.
