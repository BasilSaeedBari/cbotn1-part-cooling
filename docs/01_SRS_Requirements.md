# 01 — System Requirements Specification (SRS)

**Project:** CBotN1 Balanced Dual-Opposed 4020 Part-Cooling System (`Cooling_Duct_V3_2`)  
**Document ID:** `CBOTN1-SRS-003` | **Revision:** `3.2 (Laminar 11° Taper & Multi-Segment Downward Bend)`  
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
| Blower P–Q Curve (24 V) | `3.67 CFM` / `115 Pa` | GDSTime 4020 Dual-Ball 24 V reference curve (`~22 g` mass) |

### 2.2 Existing FEM-Verified `Top_Carriage_Mount` (Must Remain Compatible)

- **Bounding Box:** `X ∈ [21.0, 35.8]`, `Y ∈ [-22.0, +26.0]`, `Z ∈ [17.2, 63.5]` (`11.4 g`, PETG 5g FEM: `0.106 MPa`, SF `> 425×`, `5.3 µm` deflection, `1,044 Hz` 1st mode).
- **Hard Boundary:** `Cooling_Duct_V2` MUST remain strictly **`X > 35.80 mm`** for all **`Z ≥ 17.20 mm`**.

### 2.3 Hotend & Printer Keep-Out Zones (9 Mandatory Keep-Outs)

| Keep-Out ID | Component | Envelope (Relative to Nozzle Tip `(0, 0, 0)`) | Mandatory Clearance |
|---|---|---|---|
| `KO-01` | Brass Nozzle | `Z ∈ [0, 5.0]`, `R = 0.4..3.5 mm` | Duct bottom **`Z ≥ 2.80 mm`** |
| `KO-02` | Bare Heater Block | `X ∈ [-8.0, +12.0]`, `Y ∈ [-10.0, +10.0]`, `Z ∈ [5.0, 15.0]` | **`≥ 4.50 mm` radial air gap** (`X ∉ [-12.5, +16.5]` or `|Y| ≥ 14.5`) |
| `KO-03` | Heatsink | `X ∈ [-10.0, +10.0]`, `Y ∈ [-5.0, +5.0]`, `Z ∈ [20.0, 47.0]` | Zero contact |
| `KO-04` | 3010 Heatsink Fan | `X ∈ [-15.0, +15.0]`, `Y ∈ [+15.0, +25.0]`, `Z ∈ [20.0, 50.0]` | Rear arm `Z < 20.0 mm` |
| `KO-05` | Red Heater Wire Bundle | `(12, 6, 10) → (26.3, 15.9, 23.4)`, `R = 3.5 mm` | Rear arm clears cylinder |
| `KO-06` | Carriage Block | `X ∈ [-31.0, +31.0]`, `Y ∈ [-11.0, +19.0]`, `Z ∈ [21.0, 45.0]` | Arms `Z < 21.0 mm` |
| `KO-07/08` | Twin 8 mm Smooth Rods | `X = -23.0` & `+21.0`, `Z = 30.0`, `Ø8 mm` along `Y` | Clear (`Z < 21.0 mm`) |
| `KO-09` | GT2 Drive Belt | `X = -13.0`, `Z ∈ [19.0, 25.0]` along `Y` | Duct ends `X > -12.5 mm` |

---

## 3. Formal Requirements Matrix

### 3.1 Aerodynamic Requirements (`REQ-AERO`)
- **`REQ-AERO-01` (Smooth Elbow Turn):** Eliminate the 90° flat-floor plenum slam using a smooth large-radius converging elbow (`R_out ≥ 12 mm`, `R_in ≥ 10 mm`) with no major recirculation pocket.
- **`REQ-AERO-02` (Monotonic Convergence):** Cross-sectional flow area shall decrease monotonically from blower bore (`392 mm²`) to dual exit nozzles (`140–190 mm²` combined, i.e., `36%–48%` of inlet area, `2.1–2.8 : 1` contraction) to maintain a favorable pressure gradient (`dP/ds < 0`).
- **`REQ-AERO-03` (Nozzle Tangent Aiming):** Both dual-opposed exits (Front `-Y`, Rear `+Y`) shall include a straight final throat (`6–10 mm` long) whose centerline and inner wall tangents converge at **`(0, 0, -1.0 to -1.5 mm)`** (`22°–28°` downward pitch) while keeping the upper jet core below the bare heater block (`Z < 5.0 mm` at `|Y| = 10.0 mm`).
- **`REQ-AERO-04` (Front/Rear Flow Balance):** An internal splitter septum shall compensate for the blower's `-Y` offset so 3D CFD confirms a **`50% / 50% (±5%)`** mass-flow split between Front and Rear exits.
- **`REQ-AERO-05` (Slot Velocity Uniformity):** Exit velocity across each nozzle slot shall avoid starved corners (`< ±10%` variation across the core slot width).
- **`REQ-AERO-06` (Laminar `≤ 11°` Convergence / `2.6×` Taper Rule):** Whenever narrowing one duct dimension to accelerate flow, the total included convergence angle shall not exceed **`11°`** (`5.5°` per wall) — equivalently, halving a dimension requires a transition run of **no less than `2.6×` the starting dimension** (`run ≥ 5.2 × Δdim`, see [11° Taper Rule](../images/reference/aero_rule_11deg_taper.jpg)). Abrupt step contractions and sudden outward flares (`> 11°`) are prohibited to prevent boundary-layer separation.
- **`REQ-AERO-07` (Curved Multi-Segment Downward Angle Change & Zero Heater-Block Spill):** Final downward aiming toward `(0, 0, -1.0 mm)` shall turn **both** the inner roof and inner floor smoothly via a multi-segment or curved downward bend (`0° → 14° → 28°`, see [Curved Angle Change](../images/reference/aero_rule_curved_angle_change.png)) rather than ramping only the roof, keeping the entire jet strictly below `Z = 5.0 mm` at the bare heater-block edge (`|Y| = 10.0 mm`, side-wall airspeed `< 0.5 m/s`) so zero cooling air hits the heater block.

### 3.2 Mechanical & Structural Requirements (`REQ-MECH`)
- **`REQ-MECH-01` (Single Watertight Solid):** The entire duct shall be modeled as **one closed B-rep solid** with `0` interferences against `Top_Carriage_Mount`, `Blower_4020_Parametric`, and all 9 `Ghost_*` keep-outs.
- **`REQ-MECH-02` (3-Sided U-Collar & 3-Part Lock):** Provide a slip-fit 3-sided U-collar (`+0.25 mm`/side clearance, `7.0 mm` depth on `+X`/`-Y`, scroll-relieved on `+Y`) backed flush by `Top_Carriage_Mount`, plus `Duct3rdEarTab` (`Ø3.5 mm` hole at `Y = +17.5, Z = +21.5 mm`) locking Duct + Blower + Mount together.
- **`REQ-MECH-03` (Dynamic Rigidity):** Under `≥ 5g` worst-case dynamic acceleration in PETG (`E = 2,100 MPa`, yield `45 MPa`), structural FEM shall achieve Safety Factor `> 5×`, tip deflection `< 0.10 mm`, and 1st natural frequency `> 300 Hz` (well above stepper/input-shaper resonance bands).

### 3.3 Manufacturability / DfAM Requirements (`REQ-DFAM`)
- **`REQ-DFAM-01` (Zero-Support Orientation):** Flat continuous bed contact face on `+X = +57.55 mm` (`0` sliver triangles) with self-supporting slopes (`≤ 45°` external overhangs; only tiny `≤ 4.2 mm` internal nozzle bridges).
- **`REQ-DFAM-02` (Watertight Wall Thickness):** Minimum wall thickness **`≥ 1.68 mm`** (`4 × 0.42 mm` perimeters on a `0.4 mm` nozzle) everywhere, including the internal splitter septum.
- **`REQ-DFAM-03` (Thermal Material Compatibility):** Printable in PETG, ABS, or ASA with `≥ 4.5 mm` air gap to the bare heater block.

### 3.4 Simulation & Mesh Quality Requirements (`REQ-SIM`)
- **`REQ-SIM-01` (CFD-Valid Surface):** Pass FieldCraft `mesh.surface.check` with **`valid: true`, `0` self-intersections, `0` open/non-manifold edges, `0` reversed facets**.
- **`REQ-SIM-02` (FEM-Valid Volume Mesh):** Mesh cleanly in FieldCraft `mesh.tet.generate` with **`0` invalid elements** and solve both linear static and modal frequency steps without warnings.
