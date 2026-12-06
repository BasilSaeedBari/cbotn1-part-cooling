# CBotN1 Part-Cooling Duct V2 — Optimal Laminar Design Specification

**Target Fan:** Single 4020 Radial Blower (24 V, ~3.67 CFM, ~115 Pa static pressure; verified `28.0 × 19.0 mm` outer / `24.8 × 15.8 mm ≈ 392 mm²` internal bore)  
**Coordinate System:** Origin `(0, 0, 0)` = Brass Nozzle Tip | `+X` = Blower Side | `+Y` = Rear | `+Z` = Up  
**Print Material & Orientation:** PETG, `0.4 mm` nozzle, **`0.16 mm` layer height** (preferred for smooth internal boundary layers; `0.20 mm` compatible), **zero supports**, flat print bed face on **`+X = +57.55 mm`** (building upward along `-X`)  
**CAD / Verification Stack:** SolidCraft (`Toolhead redesign.sc`) + FieldCraft (`mesh.surface.check` + 3D Lattice-Boltzmann `solve.fluid`)  
**Source Requirements:** [duct_v2_requirements_and_spec.md](duct_v2_requirements_and_spec.md)

---

## 1. Research & CFD Benchmarks Applied

Studied benchmark CFD-validated toolheads (Dragon Burner v7→v8 OpenFOAM CFD, Armchair Heavy Industries A4T CFD, Voron Stealthburner) and 4020 radial blower P–Q curves:

1. **Optimal 4020 Contraction Ratio (`2.5:1` to `2.7:1`):** With a `392 mm²` internal blower bore and ~115 Pa peak static pressure, total dual-exit area of **`145–160 mm²`** (`37%–41%` of inlet) maximizes exit jet velocity without stalling the impeller.
2. **Strictly Monotonic Convergence (`dP/ds < 0` Everywhere):** Continuous area reduction (`392 → 295 → 203 → 158 → 146.8 mm²`) maintains a favorable pressure gradient through every bend, keeping the boundary layer attached and suppressing recirculation bubbles.
3. **Straight Converging Throat (`7.5 mm`) + Curved Turning/Straightening Vanes:** Kills centrifugal swirl, Dean vortices, and `-X` cross-flow skew so exit jets leave uniform across the full `20 mm` slot width.
4. **Anti-Stagnation Shear Relief (Dragon Burner v8 CFD Finding):** Purely head-on opposing jets trap an oscillating high-pressure cushion around the nozzle. A subtle **`±5°` outward toe-out** on the two outer straightening vanes helps the colliding `±Y` jets shear cleanly outward along the open `±X` escape paths, evacuating hot air away from the melt zone.
5. **Passive Asymmetric Path Balancing:** Because the 4020 outlet is offset to `-Y` (`Y ∈ [-18, +10]`), the Rear (`+Y`) arm travels farther laterally than the Front (`-Y`) arm. Setting `splitter_bias_ratio = 0.47` (`47%` Front / `53%` Rear inlet split with an `R0.84 mm` rounded splitter nose) equalizes hydraulic resistance toward a `50/50 (±5%)` split.

---

## 2. How It Looks & How It Folds (4-Stage Zero-Twist Architecture)

V1 failed CFD (90° flat-floor plenum crash) and watertight meshing (a single multi-plane loft twisting 90° + 26° simultaneously). V2 decomposes the geometry into **4 single-plane / zero-torsion stages** that never twist a cross-section against itself and stay strictly **`≤ 45°` overhang** when printed on `+X = +57.55 mm` (`-X` = Up):

### Stage 0 — 3-Sided Blower U-Collar + `Duct3rdEarTab` (`Z = 18.0` to `25.0 mm`)
- **Zero-Clipping U-Shroud:** Wraps `+X`, `-Y`, and `+Y` of the `28.0 × 19.0 mm` blower outlet (`+0.25 mm`/side clearance → `28.5 × 19.5 mm` pocket, `7.0 mm` deep, `1.80 mm` walls, `1.0 mm` stop ledge at `Z = 18.0`). Terminates cleanly at **`X = 35.85 mm`** (`0.05 mm` clearance to `Top_Carriage_Mount` at `X = 35.8`, which acts as the 4th wall).
- **Flat Print Bed Face:** `+X = +57.55 mm` continuous flat plate from `Z = 3.02` to `25.0 mm`.
- **3-Part Lock Tab (`Duct3rdEarTab`):** `3.5 mm` thick (`X ∈ [35.85, 39.35]`), `Ø9.0 mm` boss with `Ø3.5 mm` hole centered at **`(Y = +17.5, Z = +21.5)`**, supported underneath by a `45°` gusset down to the `+Y` collar wall (`Y = +12.05, Z = 16.0`).

### Stage 1 — Smooth Converging 90° `XZ` Elbow + Curved Splitter Septum (`Z = 18.0` → `X = 31.8 mm`)
- **Intake Throat (`Z = 18.0 → 16.5 mm`):** Vertical bore `X ∈ [38.1, 53.9]` (`392 mm²`), outer `-X` wall at `X = 36.3 mm` (clear of `Top_Carriage_Mount` at `X = 35.8, Z ≥ 17.2`).
- **Outer Turning Back Wall (`R_out = 13.3 mm`):** Circular arc from `(53.9, 18.0)` to horizontal `(40.6, 4.70)` (outer floor `Z = 3.02 mm ≥ 2.8 mm`). Sits on solid plastic above the `+X = 57.55` print bed face → **`0°` overhang**.
- **Inner Elbow Ceiling (`R_in = 14.0 mm`, `45° → 15°`):** Starts at `(38.1, 16.5)` at `45.0°` (`n_x = 0.707`, strictly self-supporting!) and arcs smoothly (center `(28.20, 26.40)`) to `(31.82, 12.88)` meeting the arm roof (`Z = 13.50`, internal height `8.80 mm`). Outer offset (`R = 12.2 mm`) clears `Top_Carriage_Mount` (`Z = 17.2`) at `X = 35.8` by `0.34 mm`.
- **Curved Splitter Septum:** `1.68 mm` thick (`4 × 0.42 mm`), `R0.84 mm` rounded leading edge at `Z = 17.5, Y = -4.75 mm` (`splitter_bias_ratio = 0.47`), curving gently to `Y = -5.50 mm` at `X = 31.8 mm`. Grows upward along `-X` at `≤ 25°` lateral angle (zero supports).
- **Area Progression:** `392 mm²` (inlet) → `295 mm²` (mid-bend) → **`203 mm²`** net at `X = 31.8` (`95 mm²` Front / `108 mm²` Rear).

### Stage 2 — Twin Planar-`XY` Swept Arms (`X = 31.8` → `X = +9.5 mm`, Constant `Z = 9.10 mm`)
- **Zero-Torsion S-Curves:** Both centerlines lie strictly in the horizontal plane `Z = 9.10 mm` using 2 tangent circular arcs (`R ≥ 18 mm`). Cross-sections are vertical rounded rectangles (`R_in = 2.0 mm`, `R_out = 3.68 mm`) perpendicular to the path.
- **Front Arm (`-Y`):** `(31.8, -11.5, 9.1)` → `(9.5, -21.5, 9.1)` (`24.1°` max sweep), converging `10.8 × 8.8 mm` (`92 mm²`) → `9.8 × 8.4 mm` (`79 mm²`).
- **Rear Arm (`+Y`):** `(31.8, +2.8, 9.1)` → `(9.5, +21.5, 9.1)` (`39.0°` max sweep), converging `12.3 × 8.8 mm` (`105 mm²`) → `9.8 × 8.4 mm` (`79 mm²`).
- **Clearances:** `4.92 mm` radial gap to bare heater block (`|Y| ≥ 14.92 mm`), top outer skin `Z = 15.18 mm` (clears 3010 fan `Z ≥ 20`, carriage `Z ≥ 21`, and red heater wire bundle), bottom outer skin `Z = 3.02 mm ≥ 2.8 mm`.

### Stage 3 — Tapered-Volute Headers + Straight `26.5°` Converging Exit Throats (`X = +9.5` → `-10.0 mm`)
- **Tapered-Volute Distribution Header (`X = +9.5` → `-10.0 mm`):** Parallel-`YZ`-plane 2-section loft whose outer `±Y` wall tapers linearly inward (`21.3°`) from `|Y_out| = 26.4` down to `19.2 mm` (constant static pressure across the slot), capped with a `45°` exterior nose wedge ending at `X = -11.5 mm` (clear of GT2 belt at `X = -13.0`, zero flat overhang).
- **Straight `7.5 mm` Converging Exit Throat (`X ∈ [-10.0, +10.0]`):** Purely analytic `YZ`-sketch extruded along `X`!
  - Exit mouth center: **`(0.0, ±15.6 mm, 6.30 mm)`**, downward pitch **`26.5°`**.
  - Converges at `4.6°`/wall from `5.4 mm` tall (at header) down to **`4.2 mm × 20.0 mm`** at the exit mouth.
  - **2 Curved Internal Straightening Vanes per side:** `1.26 mm` thick at `X = ±3.3 mm`, `42°` upstream scoop curving into straight exit (`±5°` outer toe-out for hot-air evacuation).
  - **Net Dual Exit Area:** `2 × (20.0 - 2.52) × 4.2 = 146.8 mm²` (**`37.4%`** of `392 mm²`, **`2.67 : 1`** contraction).
- **Verified Rays & Margins:**
  - Exit centerline hits **`(0, 0, -1.48 mm)`** (target `-1.0` to `-1.5 mm`).
  - Upper inner jet boundary passes at `Z = +4.92 mm` at heater block corner `|Y| = 10.0` (clears bare block `Z ≥ 5.0`!).
  - Lowest outer lip sits at **`Z = +2.92 mm ≥ 2.80 mm`**.
  - Outer exit face at `Z = 5.0` sits at `|Y| = 14.95 mm` (`4.95 mm ≥ 4.5 mm` radial air gap).

---

## 3. Exact SolidCraft & FieldCraft Build Commands

> **Kernel Rule:** Do NOT use `solid.shell` on lofted bodies (unsupported on NURBS faces). Build the Outer Solid first, then carve the Inner Fluid Cavity via matched smaller lofts/extrusions with `operation: "cut"`, extending `+2.0 mm` past exit planes and `+1.0 mm` past the inlet plane.

### Parameters (`parameters.add` / `parameters.change`)
`duct_wall = "1.68 mm"`, `collar_insert_h = "7.0 mm"`, `elbow_r_out = "13.3 mm"`, `elbow_r_in = "14.0 mm"`, `splitter_bias_ratio = "0.47"`, `arm_z_center = "9.1 mm"`, `slot_w = "20.0 mm"`, `slot_h = "4.2 mm"`, `throat_len = "7.5 mm"`, `impingement_angle = "26.5 deg"`, `vane_t = "1.26 mm"`.

### SolidCraft Build Sequence (`batch` with `verbose: false`)
1. **Suppress V1 duct:** `timeline.suppress` on V1 `Cooling_Duct` features.
2. **Outer Elbow + U-Collar:**
   - `sketch.create` (`XZ` at `Y = -4.0`) → `ElbowOuterSketch` → `solid.extrude` (`symmetric`, `body_name: "Cooling_Duct_V2"`, `operation: "new"`).
   - `sketch.create` (`XY` at `Z = fan_outlet_z`) → `UCollarSketch` (`X = 35.85..57.55`, open `-X`) → `solid.extrude` (`distance: "collar_insert_h"`, `operation: "join"`).
   - `solid.fillet` (`radius: 2.0`) on analytic exterior elbow edges.
3. **Outer Twin Planar-`XY` Arms:**
   - `sketch.create` (`XY` at `Z = arm_z_center`) → `ArmCenterlines` (tangent 2-arc S-curves, `R ≥ 18 mm`).
   - 3 perpendicular vertical `sketch.create` frames per arm (`{origin, x_dir, y_dir}`) with `sketch.rectangle.rounded` (`R = 2.0 + duct_wall`).
   - `solid.loft` with `centerline: {"sketch": "ArmCenterlines", "curves": [...]}` (`operation: "join"`).
4. **Outer Headers + `26.5°` Exit Throats:**
   - Two parallel `YZ` sketches (`offset: "9.5"` and `"-10.0"`) → `solid.loft` (`operation: "join"`) + `45°` `-X` nose chamfer.
   - `sketch.create` (`YZ` at `offset: "-slot_w/2 - duct_wall"`) → both Front & Rear `26.5°` chute profiles → `solid.extrude` (`distance: "slot_w + 2*duct_wall"`, `operation: "join"`).
5. **Carve Inner Fluid Cavity (`operation: "cut"`, `targets: ["Cooling_Duct_V2"]`):**
   - `ElbowInnerSketch` (`XZ`, `R_out = 13.3`, `R_in = 14.0`, `+1 mm` inlet extension) → `solid.extrude` (`cut`).
   - Inner arm rounded-rectangle sections on the same 3 station planes per arm (`R = 2.0 mm`) → `solid.loft` (`centerline`, `cut`).
   - Inner header parallel `YZ` loft (`X = +9.8` to `-9.8`, `cut`).
   - `ThroatInnerSketch` (`YZ` at `offset: "-slot_w/2"`, `5.4 → 4.2 mm` taper extending `+2.0 mm` past exit lip) → `solid.extrude` (`distance: "slot_w"`, `cut`).
6. **Join Internal Splitter Septum, Turning Vanes & `Duct3rdEarTab` (`operation: "join"`):**
   - `SplitterPath` (`XY`) → `1.68 mm` thick, `R0.84` nose → `solid.extrude` (`join`).
   - `FrontVanes` & `RearVanes` on `construct.plane.at_angle` (`-impingement_angle` / `+impingement_angle`) → 2 curved `1.26 mm` vanes per side → `solid.extrude` (`join`).
   - `EarTabSketch` (`YZ` at `X = 35.85`) → `solid.extrude` (`distance: "3.5"`, `join`) + `solid.hole` (`[35.85, 17.5, 21.5]`, `diameter: 3.5`).
7. **Pre-Export Checks:**
   - `measure {"body": "Cooling_Duct_V2"}`
   - `inspect.interference {"bodies": ["Cooling_Duct_V2"], "against": ["Top_Carriage_Mount", "Blower_4020_Parametric", "Ghost_Nozzle", "Ghost_HeaterBlock", "Ghost_Heatsink", "Ghost_HeatsinkFan", "Ghost_HeaterWires", "Ghost_Carriage", "Ghost_Belt"]}`
   - `inspect.overhang.report {"body": "Cooling_Duct_V2", "direction": [-1, 0, 0], "angle": 45}`

### FieldCraft Verification Sequence
1. `open` `Toolhead redesign.sc` (or `Cooling_Duct_V2.step`).
2. `execute` `mesh.surface.check` (`{"body": "Cooling_Duct_V2", "tolerance": 0.05}`) → require **0 self-intersections, 0 non-manifold edges, 0 reversed facets**.
3. `execute` `model.fluid_domain.create` (box `[-30, -35, -5]` to `[62, 35, 22]`, `spacing: 0.75` → `0.50 mm`, obstacles `["Cooling_Duct_V2", "Ghost_Nozzle", "Ghost_HeaterBlock"]`, blower bore velocity `w = -4.4 m/s`, ambient `pressure: 0, outflow: "convective"`).
4. `solve` (`analysis: "fluid"`), inspect slices with `show_results` (`velocity_magnitude`) and `probe` Front vs. Rear exit mass flow & peak velocity.

---

## 4. Final Outcome & Acceptance Criteria

- **Form & Fit:** Sleek twin-fang manifold (`13–17 g` PETG), flat bed face at `+X = +57.55 mm`, 0 clipping vs. `Top_Carriage_Mount` and all 9 keep-out zones, single-bolt 3-part lock via `Duct3rdEarTab`.
- **Printability:** 0 supports (`≤ 45°` overhangs everywhere), 4-perimeter (`1.68 mm`) watertight walls, print at **`0.16 mm` layer height** in glossy PETG.
- **CFD Performance:** Smooth attached flow around the `R13.3 / R14.0` elbow (no 90° recirculation bubble); dual jets (`~10–12 m/s`) converging cleanly at `(0, 0, -1.0 to -1.5 mm)` and evacuating steadily along `±X`; Front/Rear mass-flow balance within **`50/50 ± 5%`** (tuned via `splitter_bias_ratio`).
