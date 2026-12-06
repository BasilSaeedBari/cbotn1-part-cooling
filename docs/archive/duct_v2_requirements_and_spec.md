# CBotN1 Part-Cooling Duct V2 — Requirements, Geometry Reference & Remodel Plan

**Project:** CBotN1 Balanced Dual-Opposed 4020 Part-Cooling System  
**Coordinate System:** Origin `(0, 0, 0)` = Brass Nozzle Tip | `+X` = Blower Side | `+Y` = Rear | `+Z` = Up  
**Units:** Millimetres (mm), Degrees (°), Grams (g)  
**Target Material:** PETG (FDM, 0.4 mm nozzle, 0.2 mm layer height, zero-support orientation)  
**CAD / Simulation:** SolidCraft (`Toolhead redesign.sc`) + FieldCraft (Structural FEM + 3D Lattice-Boltzmann CFD)

---

## 1. Why We Are Remodeling `Cooling_Duct` (V2 Goals)

Three concrete issues were identified in V1 (from both engineering review and FieldCraft CFD validation):

1. **Harsh 90° Fan-to-Duct Plenum Turn (Turbulence & Pressure Loss):**
   - In V1, air exits the vertical 4020 blower straight down (`-Z`) into a shallow flat-bottomed plenum box and slams into a 90° turn to head horizontally (`-X` / `±Y`).
   - **V2 Requirement:** Provide a **relaxed, smooth aerodynamic transition** where the blower outlet meets the duct back/plenum — large-radius swept curve or generous tapered/curved turning vane + gradual area transition — to eliminate 90° stagnation, flow separation, and recirculation turbulence.

2. **Duct Exit Tangents Must Aim at the Nozzle Tip `(0, 0, 0)`:**
   - In V1, only the exit plane was tilted; the flow channel approaching the exit turned sharply right before the slot, so the actual jet streamlines do not cleanly converge on the nozzle tip.
   - **V2 Requirement:** Draw the **exit-tangent lines** (both the channel centerline and the inner upper/lower walls approaching each nozzle exit) so that **all exit tangents point roughly to the nozzle tip `(0, 0, 0)`** (specifically targeting `Z = -1.0` to `-1.5 mm` directly below the tip, where molten filament is deposited, while keeping the duct body `≥ 2.8 mm` above the bed).

3. **Zero Self-Intersecting Solids (CFD-Valid Watertight Geometry):**
   - FieldCraft's Lattice-Boltzmann CFD validator rejected V1 because `FrontArmOuterLoft` twisted 90° between cross-sections (`YZ` to tilted `XZ`), creating self-intersecting NURBS triangles near `(4.85, -17.58, 2.37) mm`.
   - **V2 Requirement:** Model the duct using **clean, fold-free sweeps/lofts** (or rail-guided multi-station sections with smooth orientation progression) that pass FieldCraft's `mesh.surface.check` with **0 self-intersections, 0 non-manifold edges, 0 reversed facets**, so we can run full 3D CFD velocity & front/rear balance verification.

---

## 2. Verified 4020 Radial Blower Dimensions (`FanV2` Calibrated)

All dimensions verified against physical ruler photos and test-fit prints in `FanV2/`:

| Parameter | Value | Notes |
|---|---|---|
| Housing width (`Y`) | `40.0 mm` | `Y = -18.0` to `+22.0 mm` (centered at `fan_center_y = +2.0 mm`) |
| Housing height (`Z`) | `40.0 mm` | `Z = +18.0` to `+58.0 mm` (`fan_outlet_z = 18.0 mm`) |
| Housing thickness (`X`) | `19.0 mm` | `X = +36.5` to `+55.5 mm` (`fan_center_x = 46.0 mm`, sits against mount face `X = 35.8 mm` with 0.7 mm nominal clearance/gasket) |
| **Outlet outer width (`Y`)** | **`28.0 mm`** | Flush to `-Y` side of 40 mm scroll: `Y = -18.0` to `+10.0 mm` (center `Y = -4.0 mm`) |
| **Outlet outer depth (`X`)** | **`19.0 mm`** | `X = +36.5` to `+55.5 mm` (center `X = 46.0 mm`) |
| Outlet wall thickness | `1.6 mm` | Internal bore ≈ `24.8 × 15.8 mm` (**`~392 mm²`** internal outlet area) |
| Circular intake diameter (`+X` face) | `27.0 mm` | Must remain completely unobstructed |
| **Top mounting ears (×2)** | `Ø3.3 mm` | Pitch **`34.0 mm`** along `Y` (`Y = -15.0` and `+19.0 mm`), height **`36.0 mm`** above outlet bottom (`Z = 54.0 mm`) |
| **3rd lower mounting ear (×1)** | `Ø3.3 mm` | Located at **`Y = +17.5 mm, Z = +21.5 mm`** (`3.5 mm` above `fan_outlet_z = 18.0 mm`) |
| Blower mass | `~22 g` | Used in FieldCraft 5g dynamic FEM |

---

## 3. Existing `Top_Carriage_Mount` Reference (Keep Compatible!)

The current `Top_Carriage_Mount` ([Top_Carriage_Mount.step](file:///D:/NextCloud/Documents/Jiddat3D/3DPrinting/Machines/CBotN1/exports/Top_Carriage_Mount.step)) is already **FEM-verified in FieldCraft** (PETG, 5g dynamic load: **0.106 MPa max von Mises, SF > 425×, 5.3 µm max deflection, 1,044 Hz 1st mode**). The new duct should mate cleanly with it without requiring mount changes unless necessary:

| Feature | Exact Coordinates / Dimensions |
|---|---|
| Bounding box | `X: [21.0, 35.8]`, `Y: [-22.0, +26.0]`, `Z: [17.2, 63.5]` |
| Top carriage flange | `Z = 45.0` to `49.0 mm` (`4.0 mm` thick), `X = 21.0` to `35.8 mm`, `Y = -8.0` to `+14.0 mm` |
| Top carriage M3 slots (×2) | `Y = -2.0 mm` and `Y = +8.0 mm` (`10.0 mm` pitch), centered at `X = 29.0 mm`, `7.0 mm` long X-adjustment slots |
| Vertical blower plate | `X = 31.8` to `35.8 mm` (`4.0 mm` thick), `Y = -22.0` to `+26.0 mm`, `Z = 17.2` to `63.5 mm` |
| Print bed face | Flat `+X = 35.8 mm` face (zero supports) |
| Blower mounting slots | 2 top slots at `Z = 54.0 mm`, `Y = -15.0` & `+19.0 mm`; 1 lower slot at `Z = 21.5 mm`, `Y = +17.5 mm` (vertical Z-adjustment slots + captive M3 hex nut tracks on `-X` side) |
| **3-Part Lock (Duct + Fan + Mount)** | `Cooling_Duct` must include a small mounting tab (`Duct3rdEarTab`, `Ø3.5 mm` hole) aligned with the 3rd lower blower ear at **`Y = +17.5 mm, Z = +21.5 mm`** so a single zip-tie or M3 bolt locks the duct, fan, and mount plate together without interfering with airflow |
| **Zero-Clipping Boundary** | `Cooling_Duct` must stay strictly **`X ≥ 35.8 mm`** in the blower/collar region (`Z ≥ 17.2 mm`) so it never clips into `Top_Carriage_Mount` |

---

## 4. Hotend, Carriage & Printer Keep-Out Zones

Every coordinate is relative to the brass nozzle tip `(0, 0, 0)`:

| Component | Bounding Box / Geometry | Required Clearance |
|---|---|---|
| **Brass Nozzle** | Tip at `(0, 0, 0)`, `Z = 0` to `5.0 mm`, `R = 0.4` to `3.5 mm` | Duct bottom **`Z ≥ 2.8 mm`** above nozzle tip (bed clearance) |
| **Bare Heater Block** | `X: [-8.0, +12.0]`, `Y: [-10.0, +10.0]`, `Z: [5.0, 15.0]` (`20 × 20 × 10 mm`, center `X = +2.0`) | **`≥ 4.5 mm` radial air gap** (keep PETG outside `X: [-12.5, +16.5]`, `Y: [-14.5, +14.5]` in `Z = 5..15`) |
| **Heatsink** | `X: [-10.0, +10.0]`, `Y: [-5.0, +5.0]`, `Z: [20.0, 47.0]` | Clear of duct |
| **3010 Heatsink Fan** | `X: [-15.0, +15.0]`, `Y: [+15.0, +25.0]`, `Z: [20.0, 50.0]` | Rear duct arm must stay below `Z = 20.0 mm` when passing `Y = +15..+25` |
| **Red Heater Wire Bundle** | Runs from `(12, 6, 10)` up to `(26.3, 15.9, 23.4)`, radius `3.5 mm` | Keep rear duct arm below/around wire bundle |
| **Carriage Block** | `X: [-31.0, +31.0]`, `Y: [-11.0, +19.0]`, `Z: [21.0, 45.0]` | Duct arms stay below `Z = 21.0 mm` under carriage |
| **Twin 8 mm Smooth Rods** | `X = -23.0 mm` and `X = +21.0 mm`, `Z = 30.0 mm`, `Ø8 mm` along `Y` | Clear (duct is below `Z = 21 mm`) |
| **GT2 Belt** | `X = -13.0 mm`, `Z = 19.0` to `25.0 mm` along `Y` | Keep duct `X > -11.0 mm` if `Z > 18 mm` |

---

## 5. Aerodynamic & DfAM Design Requirements for Duct V2

### Aerodynamics
1. **Smooth Plenum / Turning Transition (No 90° Slam):**
   - Blower exits downward (`-Z`) at `Z = 18.0 mm`, `X = 36.5..55.5 mm`, `Y = -18.0..+10.0 mm` (`~392 mm²` internal area).
   - Transition from vertical (`-Z`) to horizontal/angled (`-X` / `±Y`) must use a **generous sweeping bend** (e.g., inner radius `≥ 8–10 mm`, smooth outer back curve rather than a flat floor at `90°`), plus a curved internal splitter septum to divide flow cleanly between Front (`-Y`) and Rear (`+Y`) arms without stagnation pockets.
2. **Tangent-Aimed Nozzle Exits:**
   - Dual-opposed exits on Front (`-Y`) and Rear (`+Y`) sides of the nozzle.
   - The **straight/smooth final approach section** (last `6–10 mm` before each exit) must be aligned so that **tangent lines from the exit centerline and inner walls converge on the nozzle tip `(0, 0, 0)`** (aiming ~1.0–1.5 mm below the tip, ~`22°–28°` downward from horizontal).
3. **Area Ratio (Backpressure vs. Velocity):**
   - Blower internal outlet area: **`~392 mm²`**.
   - Target total exit area (Front + Rear combined): **`140–190 mm²`** (~36%–48% of blower outlet area, i.e., `70–95 mm²` per nozzle). This keeps a 4020 radial blower in its sweet spot (high exit velocity without stalling into excessive static backpressure).
   - Cross-sectional area should **converge smoothly** from the plenum to the exits (no sudden expansions that cause separation, no sharp constrictions upstream of the nozzle).
4. **Front/Rear Flow Balance:**
   - Because the blower outlet is offset to `-Y` (`Y = -18` to `+10 mm`), the Rear (`+Y`) arm has a slightly longer path than the Front (`-Y`) arm. Use the curved internal splitter / area balance so FieldCraft CFD confirms **~50/50 (±5%)** mass flow split between Front and Rear exits.

### Printability (DfAM) & Mechanical
- **Zero-support printability:** Flat bed face on `+X` (or flat bottom if redesigned) with `≤ 45°` internal/external overhangs and **0 sliver triangles** on the bed plane.
- **Wall thickness:** `≥ 1.68 mm` (`4 × 0.42 mm` perimeters) everywhere — no thin/single-wall spots.
- **Blower collar:** Slip-fit around `28.0 × 19.0 mm` blower outlet (`+0.25 mm` per-side clearance, `7.0 mm` insertion depth) + 3rd ear lock tab at `Y = +17.5, Z = +21.5 mm`.

---

## 6. Verification Checklist (Once V2 Is Modeled)

1. **SolidCraft Geometry Check:** 1 watertight solid, 0 non-manifold edges, 0 clipping vs. `Top_Carriage_Mount` and all 9 keep-out ghosts, flat bed print face.
2. **Tangent-Line Visual Check:** Overlay straight tangent rays from both duct exits in SolidCraft and verify they converge on `(0, 0, -1.0)` without hitting the nozzle/heater block.
3. **FieldCraft Surface Check (`mesh.surface.check`):** 0 self-intersections, 0 defects.
4. **FieldCraft 3D CFD (`solve.fluid`):**
   - Confirm smooth attached flow through the back/plenum turn (no big 90° recirculation bubble).
   - Confirm jets from Front and Rear exits converge cleanly at the nozzle tip `(0, 0, 0)`.
   - Measure Front vs. Rear exit velocity and mass-flow balance.
