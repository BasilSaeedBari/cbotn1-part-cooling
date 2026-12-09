# 03 — Verification & Validation Plan and Final Report (VVP)

**Project:** CBotN1 Zero-Support `≤ 11°` 4020 Part-Cooling System (`V3.2` Baseline → `V6.2` → `V6.3` → **`V6.5` Bullnose Sealed-Wall Thin Ray-Exit + Asymmetric-Blower CHT**)  
**Document ID:** `CBOTN1-VVP-006` | **Revision:** `6.5-CFD-VERIFIED (Zero-Leak Sealed V-Crotch, Asymmetric 2.80 CFM CFD & 0.25 mm 240 °C Brass/Al CHT Complete)`  
**Simulation Files (V6.5 Active):** [Cooling_Duct_V6_5_CFD.fieldcraft](../simulations/Cooling_Duct_V6_5_CFD.fieldcraft) | [Cooling_Duct_V6_5_CHT_Local.fieldcraft](../simulations/Cooling_Duct_V6_5_CHT_Local.fieldcraft)  
**Simulation Files (V6.3 Previous):** [Cooling_Duct_V6_3_CFD.fieldcraft](../simulations/v6_3/Cooling_Duct_V6_3_CFD.fieldcraft) | [Cooling_Duct_V6_3_CHT_Local.fieldcraft](../simulations/v6_3/Cooling_Duct_V6_3_CHT_Local.fieldcraft)  
**Simulation Files (V6.2 Previous):** [Cooling_Duct_V6_2_CFD.fieldcraft](../simulations/v6_2/Cooling_Duct_V6_2_CFD.fieldcraft) | [Cooling_Duct_V6_2_CHT_Local.fieldcraft](../simulations/v6_2/Cooling_Duct_V6_2_CHT_Local.fieldcraft)  
**Simulation Files (V3.2 Legacy Baseline):** [Cooling_Duct_V3_2_CFD.fieldcraft](../simulations/v3_2/Cooling_Duct_V3_2_CFD.fieldcraft) | [Cooling_Duct_V3_2_FEM.fieldcraft](../simulations/v3_2/Cooling_Duct_V3_2_FEM.fieldcraft)

---

## 0. Active V5 Verification & Validation Gate (`REQ-SIM-03`, `KO-10`, `KO-11`)

> **Mandatory V&V CFD Operating Constraints (`REQ-SIM-03` & `REQ-SIM-04`):**
> 1. **`REQ-SIM-03` (`≤ 2.80 CFM` Blower Ceiling):** All V5+ CFD simulations **MUST** run with the 4020 blower P–Q curve capped at **max `2.80 CFM` (`1,321,454 mm³/s` free delivery)** to reflect the actual 4020 fan speed on CBotN1. *(Legacy V2.0–V3.2 runs below used the `3.67 CFM` GDSTime curve.)*
> 2. **`REQ-SIM-04` (Material-Accurate CHT Heat Transfer — Brass Nozzle & Aluminum Heater Block):** Legacy V2.0–V3.2 CFDs were isothermal (adiabatic rigid obstacles). Starting with **V6.2**, all FieldCraft CFDs **MUST** enable coupled thermal-fluid CHT (`thermal.solids`) using the material parameters below:
>
> | CFD Body / Domain | Material Spec | Density `ρ` | Thermal Conductivity `k` | Specific Heat `c_p` | Role in FieldCraft CHT |
> |---|---|---|---|---|---|
> | **`Ghost_Nozzle`** | **Brass (`CuZn37-R350`)** *(FieldCraft cited library)* | `8,440 kg/m³` (`8.44e-9 t/mm³`) | **`120.0 W/(m·K)`** (`120.0 mW/(mm·K)`) | **`377 J/(kg·K)`** (`3.77e8 mJ/(t·K)`) | Conducting CHT solid coupled to `Ghost_HeaterBlock` & cooling jet |
> | **`Ghost_HeaterBlock`** | **Aluminum (`Al 6061-T6`)** *(standard machined block)* | `2,700 kg/m³` (`2.70e-9 t/mm³`) | **`167.0 W/(m·K)`** (`167.0 mW/(mm·K)`) | **`896 J/(kg·K)`** (`8.96e8 mJ/(t·K)`) | Heated conducting CHT solid (`~210–240 °C` operating regime) for direct heater-block convective loss audit |
> | **Fluid Domain** | **Air (`air`)** *(FieldCraft cited library)* | `T`-dependent | `T`-dependent | `T`-dependent | `T_amb = 20 °C` ambient inlet, `≤ 2.80 CFM` blower P–Q curve |

### V5 Pre-Simulation CAD & Geometry Gate (CFD & FEM Held Pending User Sign-Off)

| Gate Check | Requirement | Measured Evidence (`Cooling_Duct_V5` + `Top_Carriage_Mount_V5` + `Blower_4020_V5`) | Status |
|---|---|---|---|
| **Upper Ceiling (`KO-10a/b`)** | `Z ≤ 85` in `X ∈ [-31,+31]`; `Z ≤ 50` in `X ∈ (31, 43.4]` | Mount `Z_max = 49.50 mm` (`X ≤ 43.4`), Duct `Z_max = 46.75 mm` | **PASS** |
| **Far-Side Low Ceiling (`KO-10c`)** | **`Z ≤ 36.50 mm` for all `X > +43.4 mm`** | Mount `Z = 49.50`, Blower `Z = 47.75`, Duct Ear `Z = 46.75` at `X = 43.4..90.5 mm` (`+13.0 mm` over limit!) | **FAIL → V6 REDESIGN** |
| **`Y` Endstop Corridor (`KO-11`)** | `Y ∈ [-11.0, +19.0 mm]` for all `Z ≥ 21.0 mm` | Mount `Y ∈ [-10.60, +14.00]`, Blower `Y ∈ [-6.30, +12.70]`, Duct (`Z ≥ 21`) `Y ∈ [-6.30, +15.15]` | **PASS** |
| **Bed & Heater-Block Clearance** | `Z_min ≥ 2.80 mm`; block gap `≥ 4.0 mm` | Duct `Z_min = 2.99 mm`; inner nozzle gap `4.14 mm` to bare block; upper jet ray `4.86 < 5.00 mm` at block | **PASS** |
| **Assembly Interference (`REQ-MECH-01`)** | `0` clashes across all 12 bodies | SolidCraft `inspect.interference`: **`0` interferences** across Duct, Mount, Blower, and all 9 `Ghost_*` | **PASS** |
| **Bolt Boss Wall (`ECO-01`)** | `≥ 2.50 mm` uniform wall around M3 hole | `V5_EarLockBoss`: `R = 4.25 mm` around `Ø3.5 mm` hole (`2.50 mm` uniform 360° wall); flush M3 hex nut pockets on mount | **PASS** |
| **CFD Surface Quality (`REQ-SIM-01`)** | `valid: true`, `0` defects | FieldCraft `mesh.surface.check` (`tol = 0.03`): **`valid: true`**, `40,328` tris, `1` shell, **`0` self-intersections, `0` warnings**, `7,449 mm³` (`9.46 g` PETG) | **PASS** |
| **Pre-CFD Printability Export Gate** | Export `.stl`/`.3mf`/`.step` before CFD | Exported to `exports/v5/` (`Cooling_Duct_V5.stl`, `Top_Carriage_Mount_V5.stl`, `CBotN1_All_Printable_Parts_V5.3mf`, `*.step`) for user slicer inspection | **READY** |
| **3D GPU CFD (`≤ 2.8 CFM`)** | `REQ-SIM-03`, `REQ-AERO-01..07` | *Held pending user visual & slicer printability approval of V5* | **PENDING** |
| **Structural & Modal FEM (`tet10`)** | `REQ-MECH-03` (Duct + Mount) | *Held pending user visual inspection and approval of V5 CAD* | **PENDING** |

- **V5 CAD Verification Views:** [V5 Isometric](../images/simulations/v5/v5_cad_iso.png) | [V5 Intake & Ear-Lock View](../images/simulations/v5/v5_cad_iso_intake.png) | [V5 Side XZ (KO-10 Proof)](../images/simulations/v5/v5_cad_side_xz.png) | [V5 Front YZ (KO-11 Proof)](../images/simulations/v5/v5_cad_front_yz.png) | [V5 Bottom-Up Horns](../images/simulations/v5/v5_cad_bottom.png)

### V6-A & V6-B Pre-Simulation CAD & Printability Gate (`KO-10a/b/c` & `KO-12` Compliant — No CFD Yet)

Because `KO-12` (`Ø12 mm` pneumatic fitting rising `13 mm` above `Ghost_Carriage` at `(0, 0, Z = 45..58)` + PTFE tube) precludes placing a `40 × 40 × 19 mm` blower inside `Zone A` without violating `KO-11` (`Y ∈ [-11, +19]`), two `KO-10a/b/c`- & `KO-12`-compliant outside-mounted V6 architectures were built, verified watertight, and exported to `exports/v6_a/` and `exports/v6_b/` for visual & slicer review before running the `≤ 2.8 CFM` CFD:

| Metric | **V6-A (`-12°` Nose-Down Tilted Outside)** | **V6-B (`0°` Flat-Horizontal Outside)** |
|---|---|---|
| **Blower Orientation & Height** | `-12°` nose-down (`Z ∈ [4.95, 31.90 mm]`), `Ø27 mm` intake open downward | `0°` flat horizontal (`Z ∈ [13.00, 32.00 mm]`), `13.0 mm` bed clearance, `Ø27 mm` intake open downward |
| **`KO-10a/b` (`X ≤ 43.4`)** | **PASS** (`Mount Z_max = 49.20 ≤ 50.0 mm`; `Zone A` 100% open) | **PASS** (`Mount Z_max = 49.20 ≤ 50.0 mm`; `Zone A` 100% open) |
| **`KO-10c` (`X > 43.4`, `Z ≤ 36.5`)** | **PASS** (`Mount Z_max = 35.92 ≤ 36.50 mm` everywhere in `Zone C`) | **PASS** (`Mount Z_max = 36.00 ≤ 36.50 mm` everywhere in `Zone C`) |
| **`KO-12` (Pneumatic Fitting)** | **PASS** (`100%` clear — `X_min = 21.0` on mount flange) | **PASS** (`100%` clear — `X_min = 21.0` on mount flange) |
| **`KO-11` (`Y` Switch Corridor)** | Visual check: `Y ∈ [-16.75, +24.75]` (`+5 mm`/side) at `X = 40..84, Z ≤ 35.9` | Visual check: `Y ∈ [-16.75, +24.75]` (`+5 mm`/side) at `X = 44..84, Z ≤ 36.0` |
| **Interferences (All 13 Bodies)** | **`0` interferences** across Duct, Mount, Blower & all 10 `Ghost_*` | **`0` interferences** across Duct, Mount, Blower & all 10 `Ghost_*` |
| **Duct Mass & Watertight Mesh** | **`7.91 g`** PETG (`6,225 mm³`, `Z_min = 2.89 mm`), **`valid: true`, `0` defects** (`33,306` tris) | **`8.47 g`** PETG (`6,670 mm³`, `Z_min = 2.98 mm`), **`valid: true`, `0` defects** (`32,284` tris) |
| **Mount Mass & Printability** | **`14.61 g`** PETG (`11,507 mm³`), laid flat on `-12°` deck face | **`13.57 g`** PETG (`10,685 mm³`), pure `0°` orthogonal flat deck face |
| **Key Advantage** | **Straightest `-12°` shot under carriage** (lowest flow turn loss for `2.8 CFM`) | **Pure `0°` orthogonal printing + `13.0 mm` high bed clearance** |
| **Preview Renders** | [Iso](../images/simulations/v6_a/v6a_cad_iso.png) \| [Side XZ](../images/simulations/v6_a/v6a_cad_side_xz.png) \| [Bottom](../images/simulations/v6_a/v6a_cad_bottom.png) | [Iso](../images/simulations/v6_b/v6b_cad_iso.png) \| [Side XZ](../images/simulations/v6_b/v6b_cad_side_xz.png) \| [Bottom](../images/simulations/v6_b/v6b_cad_bottom.png) |
| **Pre-CFD Exports** | [`exports/v6_a/`](../exports/v6_a/) (`STL`, `3MF`, `STEP`) | [`exports/v6_b/`](../exports/v6_b/) (`STL`, `3MF`, `STEP`) |

### V6.1 Zero-Support DfAM Upgrade (`V6-A` Architecture — `REQ-DFAM-01` PASS Across ALL 3 Printable Parts!)

Following user DfAM review, `REQ-DFAM-01` was promoted to a **mandatory 100% zero-support build gate** verified by SolidCraft `inspect.overhang.report` (`45°` limit). **V6.1** retains `V6-A`'s straight-shot `-12°` blower placement (`Blower_4020_V6A`) while re-engineering the mount and duct for support-free printing:

| V6.1 Part | Print Orientation (`body.print_face`) | Measured `45°` Overhang Audit | Mass (PETG) | `KO-10a/b/c`, `KO-12` & Mesh Check |
|---|---|---|---|---|
| **`Mount_CarriageBracket_V6_1`** | Flat on `-Y = -10.6 mm` side | **`0.00 mm²` external overhangs** (`46.2 mm²` = `4×` tiny `Ø3.5 mm` bolt bores only) | **`6.05 g`** (`4,767 mm³`) | `X ∈ [21.0, 43.15 ≤ 43.4]`, `Y ∈ [-10.6, +18.6]`, `Z ≤ 49.2 ≤ 50.0` — **PASS** |
| **`Mount_BlowerDeck_V6_1`** | Flat on `w = 19.3 mm` plate face | **`0.00 mm²` external overhangs** (`3×` M3 hex nut pockets open upward) | **`8.33 g`** (`6,562 mm³`) | `Z_max = 35.92 ≤ 36.50 mm` (`KO-10c` PASS!) |
| **`Cooling_Duct_V6_1`** | Flat upright on **`Z = 2.95 mm`** base | **`0.00 mm²` external overhangs** (`Z = 2.95 mm` flat from tips to collar/ear boss; `45°` gabled internal arch leaves only `3.0–3.6 mm` crown bridge) | **`9.78 g`** (`7,701 mm³`) | **`0` interferences** (all 14 bodies); FieldCraft `mesh.surface.check`: **`valid: true`, `0` defects** (`32,228` tris) |

- **V6.1 Zero-Support Previews:** [V6.1 Side XZ](../images/simulations/v6_1/v61_cad_side_xz.png) | [V6.1 Isometric](../images/simulations/v6_1/v61_cad_iso.png) | [V6.1 Bottom Flat Base](../images/simulations/v6_1/v61_cad_bottom.png)
- **V6.1 Slicer-Ready Exports (Superseded by V6.2 `≤ 11°` Gate):** [`exports/v6_1/`](../exports/v6_1/)

### V6.2 Zero-Support + Strictly `≤ 11°` Per-Segment Convergence Upgrade (`REQ-DFAM-01` + `REQ-AERO-06` PASS!)

Following user audit, `REQ-AERO-06` was hardened to enforce the **`≤ 11.0°` included convergence / `2.6×` run rule (`|Δdim| / run ≤ 2 tan(5.5°) = 0.1925`, zero outward flare)** across **every individual duct segment** from blower outlet (`S0`) to nozzle exit (`S7`) — eliminating V6.1's `12.6°–20.1°` height drops and `14.9°` lateral flare. **V6.2** sets the 4020 blower at `-9.5°` nose-down (`O = [60.0, 0, 5.0]`), extending the internal path run to `62.3+ mm` so every single segment converges at **`9.73°–10.45° < 11.0°`** while maintaining 100% zero-support printability and all 12 keep-outs (`KO-01..KO-12`):

#### V6.2 Per-Segment `≤ 11°` Convergence Audit (`S0 → S7`, Both Arms)

| Segment | Centerline Run `ds` (`mm`) | Height `H` (`mm`) | `ΔH` (`mm`) | Height Angle `θ_H` (`°`) | Width `W_in` F / R (`mm`) | Width Angle `θ_W` F / R (`°`) | `≤ 11.0°` & `0°` Flare |
|---|---|---|---|---|---|---|---|
| **`S0 → S1`** (`(58.0, -8.85/+4.25) → (46.0, -12.0/+9.8)`) | `12.4` / `13.2` | `15.00 → 12.75` | `-2.25` | **`10.37°`** / `9.74°` | `11.10 → 11.10` / `12.30 → 11.80` | **`0.00°`** / `2.17°` | **PASS** |
| **`S1 → S2`** (`→ (33.5, -16.8/+16.4)`) | `13.4` / `14.1` | `12.75 → 10.30` | `-2.45` | **`10.45°`** / `9.93°` | `11.10 → 11.10` / `11.80 → 11.40` | **`0.00°`** / `1.63°` | **PASS** |
| **`S2 → S3`** (`→ (22.0, -21.5/+21.5)`) | `12.5` / `12.6` | `10.30 → 8.05` | `-2.25` | **`10.29°`** / `10.21°` | `11.10 → 11.10` / `11.40 → 11.10` | **`0.00°`** / `1.36°` | **PASS** |
| **`S3 → S4`** (`→ (12.5, ±24.8)`) | `10.4` | `8.05 → 6.20` | `-1.85` | **`10.17°`** | `11.10 → 11.10` | **`0.00°`** | **PASS** |
| **`S4 → S5`** (`→ (7.0, ±22.8)`) | `5.85` | `6.20 → 5.15` | `-1.05` | **`10.26°`** | `11.10 → 11.10` | **`0.00°`** | **PASS** |
| **`S5 → S6`** (`→ (3.95, ±17.9)`) | `5.77` | `5.15 → 4.15` | `-1.00` | **`9.90°`** | `11.10 → 11.10` | **`0.00°`** | **PASS** |
| **`S6 → S7`** (`→ (3.46, ±15.6)`, `29.5°` roof / `23.0°` floor) | `2.35` | `4.15 → 3.75` | `-0.40` | **`9.73°`** | `11.10 → 11.10` | **`0.00°`** | **PASS** |

- **Heater-Block Thermal Isolation (`REQ-AERO-07`):** Exit roof `Z_t = 7.90 mm` at `|Y| = 15.6 mm` with `29.5°` downward roof aim gives upper jet ray `Z_ray(|Y| = 10.2) = 4.85 mm < 5.00 mm` (below bare heater block bottom `Z = 5.00 mm`), with **`4.29 mm`** physical air gap to the bare block and `~78.1 mm²` combined exit area.

#### V6.2 Zero-Support DfAM, Keep-Out & Watertight Mesh Gate (CFD & FEM Held Pending User Sign-Off)

| V6.2 Part | Print Orientation (`body.print_face`) | `45°` Overhang Audit (`REQ-DFAM-01`) | Mass (PETG) | Keep-Out, Interference & Mesh Check |
|---|---|---|---|---|
| **`Mount_CarriageBracket_V6_2`** | Flat on `-Y = -10.6 mm` side | **`0.00 mm²` external overhangs** | **`6.36 g`** (`5,008 mm³`) | `X ∈ [21.0, 42.87 ≤ 43.4]`, `Y ∈ [-10.6, +18.6]`, `Z ≤ 49.2 ≤ 50.0` (`KO-10a/b`, `KO-12` PASS) |
| **`Mount_BlowerDeck_V6_2`** | Flat on `w = 19.3 mm` plate face | **`0.00 mm²` external overhangs** (`3×` top M3 hex nut pockets) | **`11.10 g`** (`8,744 mm³`) | **`Z_max = 34.37 ≤ 36.50 mm`** (`2.13 mm` margin under `KO-10c`!) |
| **`Cooling_Duct_V6_2`** | Flat upright on **`Z = 2.95 mm`** base | **`0.00 mm²` external overhangs** (`45°` gabled internal arch; `3.1–4.1 mm` crown bridge) | **`13.56 g`** (`10,675 mm³`) | **`0` interferences** (all 14 bodies); FieldCraft `mesh.surface.check` (`tol = 0.03`): **`valid: true`, `26,850` tris, `1` shell, `0` reversed facets, `0` sharp defects, `0` warnings** |
| **3D GPU CHT-CFD (`≤ 2.80 CFM`, `240 °C` Brass/Al)** | `REQ-SIM-03`, `REQ-SIM-04`, `REQ-AERO-01..07` | **Two-Stage Zero-Compromise Solve Complete:** Stage 1 (`0.75 mm`, `805k` cells): **`379,800 mm³/s` (`0.805 CFM`) @ `72.0 Pa`**, **`49.92% / 50.08%`** split, **`12.38 m/s` peak**; Stage 2 (`0.25 mm`, `2.31M` cells CHT): **`23.40 W`** total loss (`58.5%` of 40 W), duct tips **`20–25 °C`**, melt-pool air **`31.4 °C`** | **VERIFIED** *(see trade-offs below)* |
| **Structural & Modal FEM (`tet10`)** | `REQ-MECH-03` (Duct + 2-Piece Mount) | *Optional follow-up (not yet run on V6.2; V3.2 baseline passed at SF `450×`, `495 Hz`)* | **PENDING** |

- **V6.2 CAD Previews:** [V6.2 Isometric](../images/simulations/v6_2/v62_cad_iso.png) | [V6.2 Side XZ (`≤ 11°` Taper & `KO-10c` Proof)](../images/simulations/v6_2/v62_cad_side_xz.png) | [V6.2 Bottom Flat Print Base](../images/simulations/v6_2/v62_cad_bottom.png)
- **V6.2 CFD & Thermal CHT Visuals:** [V6.2 Side Velocity X=0](../images/simulations/v6_2/v62_cfd_side_x0.png) | [V6.2 Bottom-Up Nozzle Halo Z=1.2](../images/simulations/v6_2/v62_cfd_bottom_z1.png) | [V6.2 Top Velocity Slice Z=5](../images/simulations/v6_2/v62_cfd_top_z5.png) | [V6.2 Thermal CHT X=0 (`240 °C` Al/Brass)](../images/simulations/v6_2/v62_cfd_temp_x0.png)
- **V6.2 Slicer-Ready Exports (All Laid Flat on Tagged Print Faces!):** [`exports/v6_2/`](../exports/v6_2/) (`CBotN1_All_Printable_Parts_V6_2.3mf`, `Cooling_Duct_V6_2.stl`, `Mount_CarriageBracket_V6_2.stl`, `Mount_BlowerDeck_V6_2.stl`, `*.step`)

### V6.3 Pre-Simulation CAD & Printability Gate (Option 3: Thin Nozzle-Perspective Ray Exits + Hybrid Offset/Curved Scoop Splitter — No CFD Yet)

Built directly on V6.2's proven `-9.5°` blower & 2-piece zero-support mount (`Mount_CarriageBracket_V6_2` + `Mount_BlowerDeck_V6_2`, `Z_max = 34.37 ≤ 36.50 mm` under `KO-10c`), **`Cooling_Duct_V6_3`** implements both new requirements (`REQ-AERO-08` & upgraded `REQ-AERO-04` / `REQ-SIM-05`):

| V6.3 Engineering Gate | Measured Specification (`Cooling_Duct_V6_3`) | Status |
|---|---|---|
| **Thin High-Pressure Exits (`REQ-AERO-08`)** | `W_in = 9.60 mm × H_vert = 3.10 mm` (`45°` gable, `4.50 mm` crown) → **`41.9 mm²` normal exit area** (`-46%` vs. V6.2's `78 mm²` for **`+25–30%` higher pressure**) | **PASS** |
| **Nozzle-Perspective Curved Throat (`REQ-AERO-08`)** | Full **`7.0 mm` curved `0° → 12.5° → 25.9°`** downward bend (`23.9°` floor / `27.9°` roof) aligned **purely along `±Y` at `X = 0.00 mm`** (zero `-X` skew!): top ray clears bare block at **`Z = 4.67 < 5.00 mm`**, arrives at `Y = 0` at **`Z = -0.61 < 0.00 mm`**, centerline hits **`(0, 0, -1.53 mm)`** | **PASS** |
| **Hybrid Offset + Curved Scoop Splitter (`REQ-AERO-04`)** | Sharp `~0.8 mm` curved airfoil nose shifted **`3.15 mm` toward fast `-Y` scroll wall** (`Y = -5.15 mm` at `X = 60.5`): Front takes **`9.60 mm` (`38%`)** fast air; Rear scoops **`14.90 mm` (`62%`)** & tapers `14.90 → 9.60 mm` at **`≤ 6.8° < 11°`** | **PASS** |
| **Per-Segment `≤ 11°` Rule (`REQ-AERO-06`)** | All 16 segments (`S0→S8`, `74.3 / 77.1 mm` run): **`θ_H = 3.18°–10.42° ≤ 11.0°`**, **`θ_W = 0.00°–7.21° ≤ 11.0°`**, **`0.00°` outward flare** | **PASS** |
| **Zero-Support & Interferences (`REQ-DFAM-01`, `KO-01..12`)** | Dead-flat `Z = 2.95 mm` base (`15.97 g` PETG, `12,577 mm³`), **`0` interferences** across all 14 bodies; `45°` overhang audit shows only internal `4.5 mm` gable crown bridge + `6.49 mm²` pocket lip | **PASS** |
| **CFD Surface Mesh (`REQ-SIM-01`)** | FieldCraft `mesh.surface.check` (`tol = 0.03`): **`valid: true`**, `37,340` tris, `1` shell, **`0` reversed facets, `0` sharp defects, `0` warnings** | **PASS** |
| **Asymmetric `≤ 2.80 CFM` CFD & `240 °C` CHT (`REQ-SIM-03/04/05/06`)** | **Complete Two-Stage Solve:** Stage 1 (`867k` cells, 65/35 asymmetric `135/78 Pa` scroll → `77.6/22.4%` at fan): **`+12.18 Pa`** nozzle stagnation (**`+174%` vs V6.2**), **`+14.98 Pa`** melt pool (**`+127%` vs V6.2**, beats V3.2!), **`9.53 / 7.67 m/s`** approach (**`+148%`!**), **`29.5°/32.1°`** downward aim, **`-90%`** lower-block corner pressure, **`54.4% / 45.6%`** exit split; Stage 2 (`2.39M` cells, `0.25 mm` CHT): **`17.79 W`** bare hotend load (**`-24.0%` vs V6.2**), melt pool **`26.64 °C`**, duct tips **`20–23 °C`**. *(Caught `~0.35–0.45 mm` Front inner-wall pinch at `X ≈ 50–56 mm` → fix in V6.3.1 before printing!)* | **VERIFIED — POLISH PINCH IN V6.3.1** |

- **V6.3 CAD & Cutaway Previews:** [V6.3 Nozzle-Ray Cutaway X=0](../images/simulations/v6_3/v63_cad_section_x0.png) | [V6.3 Curved Scoop Splitter Cutaway Z=9](../images/simulations/v6_3/v63_cad_section_z9.png) | [V6.3 Isometric](../images/simulations/v6_3/v63_cad_iso.png) | [V6.3 Side XZ](../images/simulations/v6_3/v63_cad_side_xz.png) | [V6.3 Bottom Flat Base](../images/simulations/v6_3/v63_cad_bottom.png)
- **V6.3 Calibrated Colorbar CFD & Thermal CHT Visuals (`REQ-SIM-06`):** [X=0 Wireframe Cross-Section](../images/simulations/v6_3/v63_cfd_section_x0_wire.png) | [Z=8 Internal Arm & Splitter Section](../images/simulations/v6_3/v63_cfd_section_z8_wire.png) | [X=0 Shaded Velocity](../images/simulations/v6_3/v63_cfd_side_x0.png) | [Z=1.2 Nozzle Halo (Zero -X Skew!)](../images/simulations/v6_3/v63_cfd_bottom_z1.png) | [3D Streamlines](../images/simulations/v6_3/v63_cfd_streamlines.png) | [X=0 Thermal CHT 240 °C](../images/simulations/v6_3/v63_cfd_temp_x0.png)
- **V6.3 Slicer-Ready Exports (Superseded by V6.4 Wall-Pinch Fix):** [`exports/v6_3/`](../exports/v6_3/)

### V6.4 Pre-Simulation CAD, Wall-Thickness & Printability Gate (All 7 Aerodynamic & DfAM Refinements — No CFD Yet)

**`Cooling_Duct_V6_4`** resolves every finding from V6.3's asymmetric CFD and implements all 7 aerodynamic & DfAM upgrades on V6.2's proven `-9.5°` zero-support mount (`KO-10a/b/c`, `KO-12`, `0` interferences):

| V6.4 Engineering Upgrade | Measured Specification (`Cooling_Duct_V6_4`) | Status |
|---|---|---|
| **1. Sealed V-Crotch Walls (`REQ-DFAM-02`)** | Matched 11-section inner/outer control planes (`S0b` at `X = 52.0` + `STop` at `X = 60.5`): **`1.50 mm` uniform side walls EVERYWHERE**, `1.40 mm` septum at `X = 58` (`6.80 mm` at `X = 52`) — **ZERO wall pinch** (visually verified in `v64_cad_section_z9.png`!) | **PASS** |
| **2. Nudged Curved Scoop (`REQ-AERO-04`)** | Sharp `0.90 mm` curved airfoil nose shifted **`-1.45 mm` further toward `-Y`** (`Y = -6.15 mm` at `X = 60.5`): Front takes **`33.9%` (`8.40 mm`)** fast outer air; Rear scoops **`63.5%` (`16.10 mm`)** to dial asymmetric split from `54.4/45.6%` to `~50/50%` | **PASS** |
| **3. Continuous Steady Arm Taper (`REQ-AERO-06`)** | Rear arm narrows steadily `16.1 → 15.0 → 13.85 → 12.4 → 10.35 → 8.7 → 8.20 mm` **before** the U-turn; all 18 segments (`73.2 / 76.1 mm` run) strictly obey **`θ_H = 6.41°–10.57° ≤ 11.0°`**, **`θ_W = 0.00°–9.83° ≤ 11.0°`**, **`0.00°` outward flare** | **PASS** |
| **4. Tighter Low-Dead-Zone U-Turn** | Tightened bend radius `R = 8.5 → 7.0 mm` (`-18%`) and slimmed bend width `9.6 → 8.2 mm` (`-15%`), shrinking overall duct width by **`4.5 mm`** (`Y ∈ [-33.73, +33.72]`) so pre-accelerated flow hugs the bend with no vane drag | **PASS** |
| **5. Shorter Free Jet + `7.0 mm` Aligned Throat (`REQ-AERO-08`)** | Moved exits inward to exact **`KO-02` `4.00 mm` limit (`|Y| = 14.00 mm`)** with a **`7.0 mm` straight aligned `25.5°` downward throat** (`22.5°` floor / `28.5°` roof): `H_perp = 2.75 mm` (`2.6–3.0 mm` target), `Z_top(|Y|=10) = 4.78 < 5.00 mm`, `Z_top(0) = -0.65 < 0.00 mm`, centerline hits **`(0, 0, -1.25 mm)`** | **PASS** |
| **6. Flush Sealed Intake Collar** | Matched `S0` inner height flush to **`15.70 mm`** (`Z = 6.55..22.25`, eliminating V6.3's `0.8 mm` roof step) and tightened collar pocket to **`+0.15 mm`/side** (`28.3 × 19.3 mm`) around `Blower_4020_V6_2` | **PASS** |
| **7. Rounded 8-Pt Exit Slot (`REQ-AERO-05`)** | 8-point octagonal-elliptical internal cross-section (`0.50 mm` `45°` bottom fillets + `45°` upper gable, `4.50 mm` crown bridge, ZERO sharp 90° corners) → **`42.7 mm²` vertical (`38.5 mm²` normal)** uniform high-speed slot | **PASS** |
| **Zero-Support, Interferences & Surface Mesh** | `17.01 g` PETG (`13,398 mm³`), flat `Z = 2.95 mm` base, **`0` interferences** across all 14 bodies; FieldCraft `mesh.surface.check` (`tol = 0.03`): **`valid: true`, `34,970` tris, `1` shell, `0` reversed facets, `0` warnings** | **PASS** |
| **Asymmetric `≤ 2.80 CFM` CFD + `240 °C` CHT (`REQ-SIM-03..06`)** | *Held pending user visual & slicer printability approval of V6.4* | **PENDING** |

- **V6.4 CAD & Wall-Audit Cutaways:** [V6.4 Z=9.5 Wall-Seal & Curved Scoop Cutaway](../images/simulations/v6_4/v64_cad_section_z9.png) | [V6.4 X=0 Aligned Throat & Rounded Slot Cutaway](../images/simulations/v6_4/v64_cad_section_x0.png) | [V6.4 Isometric](../images/simulations/v6_4/v64_cad_iso.png) | [V6.4 Side XZ](../images/simulations/v6_4/v64_cad_side_xz.png) | [V6.4 Bottom Flat Base](../images/simulations/v6_4/v64_cad_bottom.png)
- **V6.4 Slicer-Ready Exports (Superseded by V6.5 Bullnose & Thin Exit):** [`exports/v6_4/`](../exports/v6_4/)

### V6.5 Pre-Simulation CAD, Bullnose Printability & Surface-Check Gate (All 6 User Review Items Resolved — No CFD Yet)

**`Cooling_Duct_V6_5`** directly resolves every item raised in the V6.4 engineering review before CFD:

| Review Item | V6.5 Measured Verification (`Cooling_Duct_V6_5`) | Status |
|---|---|---|
| **1. Single Watertight Solid (`REQ-MECH-01`, `REQ-SIM-01`)** | Parallel dark line in `Z = 9.5` view confirmed as inner `0.35 mm` bottom-chamfer render edge (NOT a gap/sliver). FieldCraft `mesh.surface.check` (`tol = 0.03`): **`valid: true`, `shells: 1`, `void: false`, `46,320` tris, `0` reversed facets, `0` warnings** | **PASS** |
| **2. Thinner Exit Height (`REQ-AERO-08`)** | Thinned exit height `-15%` to **`H_perp = 2.55 mm`** (`H_vert = 2.85 mm`, `38.3 mm²` vertical / `34.3 mm²` normal 8-pt rounded slot); all 18 segments strictly **`≤ 10.70° ≤ 11.0°`** (`0.00°` flare) | **PASS** |
| **3. Deliberate Entry Asymmetry (`REQ-AERO-04`)** | Confirmed Rear (`+Y`, upper) was the weaker V6.3 arm (`45.6%`, `7.56 m/s`) vs. Front (`-Y`, lower, `54.4%`, `10.35 m/s` on 77.6%-pressure scroll wall). V6.5 sets **Front `31.5%` (`7.80 mm`)** vs. **Rear `61.7%` (`15.30 mm`)** to balance toward `50/50%` | **PASS** |
| **4. Blunt `R = 0.85 mm` Bullnose Crotch (`REQ-DFAM-02`)** | Replaced thin sharp tip with a **`-9.5°`-aligned `R = 0.85 mm` (`Ø1.70 mm ≥ 1.68 mm`, 4 solid perimeters!) rounded bullnose** right at the blower mouth (`0` interference, thickening to `7.58 mm` within `6 mm`) | **PASS** |
| **5. Steadier Middle Arm Taper & Tighter U-Turn** | Rear tapers smoothly `15.30 → 14.15 → 12.65 → 10.25 → 8.35 → 7.60 mm` (`≤ 9.90°`) before the tightened **`R = 6.80 mm` (`W = 7.60 mm`)** U-turn (`Y ∈ [-33.41, +33.40]`, `5.2 mm` slimmer than V6.3) | **PASS** |
| **6. `KO-02` `4.20 mm` Gap & Downward Pitch** | Symmetric **`4.20 mm`** bare-block gap (`|Y| = 14.20 mm`, within `4.0–4.5 mm`) with `7.0 mm` straight **`26.5°`** throats (`23.2°` floor / `29.7°` roof): `Z_top(10) = 4.35 < 5.00 mm`, `Z_top(0) = -1.36 < 0.00 mm`, centerline `(0, 0, -1.75 mm)` | **PASS** |
| **Interferences & Zero-Support (`KO-01..12`, `REQ-DFAM-01`)** | **`0` interferences** across all 14 bodies; `16.67 g` PETG (`13,126 mm³`), dead-flat `Z = 2.95 mm` base (`4.50 mm` internal crown bridge) | **PASS** |
| **Asymmetric `≤ 2.80 CFM` CFD + `240 °C` CHT (`REQ-SIM-03..06`)** | **Complete Two-Stage Zero-Compromise Solve:** Stage 1 (`836,352` cells, `0.75 mm`, `t = 0.044 s`, `0.0182%` mass error, `max_mach = 0.0940`): **ZERO V-crotch wall leak** (`154.8k` mid-arm → `157.6k mm³/s` exit, `0.334 CFM`), **`55.25% / 44.75%`** exit split, **`11.63 m/s`** peak, **`36.8°/36.7°`** downward aim, **`0.30–0.52 m/s`** bare heater-block side calm, **`+1.38 / +1.23 Pa`** lower-block corner (`-94%` vs V6.2!), **`-1.46 / +1.48 m/s`** dead-center `X = 0` bilateral splash; Stage 2 (`2,257,920` cells, `0.25 mm`, `τ_T = 0.5051`, matched **`102.0%`** to Stage 1): **`14.29 W`** bare hotend load (**`35.7%` of 40 W**, `-19.7%` vs V6.3 & `-38.9%` vs V6.2!), **`19.66 °C`** ambient melt-pool air, **`17.4–20.6 °C`** duct tips! | **VERIFIED (ZERO LEAK)** |

- **V6.5 CAD & Cutaway Previews:** [V6.5 Z=9.5 Bullnose & Steady Taper](../images/simulations/v6_5/v65_cad_section_z9.png) | [V6.5 X=0 Thin 2.55 mm Rounded Throat](../images/simulations/v6_5/v65_cad_section_x0.png) | [V6.5 Isometric](../images/simulations/v6_5/v65_cad_iso.png) | [V6.5 Side XZ](../images/simulations/v6_5/v65_cad_side_xz.png) | [V6.5 Bottom Flat Base](../images/simulations/v6_5/v65_cad_bottom.png)
- **V6.5 Calibrated Colorbar CFD & Thermal CHT Visuals (`REQ-SIM-06`):** [X=0 Wireframe Cross-Section](../images/simulations/v6_5/v65_cfd_section_x0_wire.png) | [Z=8 Internal Arm & Bullnose Section (Zero Leak!)](../images/simulations/v6_5/v65_cfd_section_z8_wire.png) | [X=0 Shaded Velocity](../images/simulations/v6_5/v65_cfd_side_x0.png) | [Z=1.2 Nozzle Halo (Zero -X Skew!)](../images/simulations/v6_5/v65_cfd_bottom_z1.png) | [3D Streamlines](../images/simulations/v6_5/v65_cfd_streamlines.png) | [X=0 Thermal CHT 240 °C](../images/simulations/v6_5/v65_cfd_temp_x0.png)
- **V6.5 Slicer-Ready Exports (All 3 Parts Laid Flat on Bed!):** [`exports/v6_5/`](../exports/v6_5/) (`CBotN1_All_Printable_Parts_V6_5.3mf`, `Cooling_Duct_V6_5.stl`, `Mount_CarriageBracket_V6_2.stl`, `Mount_BlowerDeck_V6_2.stl`, `*.step`)

### V6.5 Detailed Two-Stage Asymmetric-Blower CFD & `0.25 mm` Thermal CHT Results

- **Stage 1 (`Cooling_Duct_V6_5_CFD.fieldcraft`, `836,352` cells, `0.75 mm`, `dt = 3.5 µs`, `12,571` steps, `t = 0.044 s`, `0.0182%` mass error, `max_mach = 0.0940`, `within_study_envelope: true`):**
  - Twin asymmetric `-X` fan zones sealed inside collar bulkhead (`X ∈ [57.0, 58.5]`, `Z ∈ [5.8, 24.2]`), `65/35%` free delivery (`1,321,454 mm³/s = 2.80 CFM` exact total), `135 / 78 Pa` stall → operating point **`Fan_OuterScroll_Fast = 188,168 mm³/s` (mean `187,095`) @ `113.1 Pa` (measured `109.2 Pa`)** vs. **`Fan_InnerTongue_Slow = -12,523 mm³/s` (mean `-11,769`) @ `78.0 Pa` (measured `77.9 Pa`)** → net fan intake **`175,645 mm³/s` (`0.372 CFM`)**. *(Because V6.5 sealed V6.3's `~95k mm³/s` wall leak AND thinned the combined normal exit area to `34.3 mm²`, plenum static pressure climbed to `~109–112 Pa`, exceeding the `78 Pa` slow-tongue stall and driving mild `-12.5k mm³/s` internal recirculation across the slow half.)*
  - **ZERO V-Crotch Wall Leak Verified (`RSK-07` CLOSED):** Discrete cell-by-cell integration confirms exact conservation from mid-arm to exit throat:
    - **Mid-Arm (`X = 20.625 mm`):** Front `-Y` = **`85,620 mm³/s` (`55.30%`)** | Rear `+Y` = **`69,208 mm³/s` (`44.70%`)** | Total = **`154,828 mm³/s` (`0.328 CFM`)**.
    - **Exit Throat (`Y = ±15.375 mm`):** Front `-Y` = **`87,089 mm³/s` (`55.25%`)** | Rear `+Y` = **`70,546 mm³/s` (`44.75%`)** | Total = **`157,635 mm³/s` (`0.334 CFM`)**.
    - Split is preserved to `0.05%` and total flow conserves within `1.8%` discrete voxel tolerance (confirming `0` wall-pinch leakage, visually verified in `v65_cfd_section_z8_wire.png`!).
  - **Jet Kinematics & Symmetry:** Global peak **`11.63 m/s`** (`final 11.59 m/s`), symmetric exit jet cores (`8.17 / 8.47 m/s` at `(0, ±13.5, 4.8)` with `vx = -0.12 / -0.07 m/s` — virtually zero `-X` skew!), steep **`36.8° / 36.7°`** downward aim clearing far below the bare heater block, and mirror-symmetric bilateral splash at `(±2, 0, -1.5)` (`vx = -1.46 / +1.48 m/s`, `P = +4.68 / +4.62 Pa`) and `(±4, 0, -1.5)` (`vx = -1.87 / +1.85 m/s`, `P = +1.87 / +1.73 Pa`).
- **Stage 2 (`Cooling_Duct_V6_5_CHT_Local.fieldcraft`, `2,257,920` cells, `0.25 mm`, genuine 20 °C `Air`, `dt = 3.75 µs`, `3,000` steps, `t = 0.01125 s`, `τ_T = 0.50510 ≥ 0.505`):**
  - **Exact `±5%` Flow Match (`102.0%`):** Local `-X` arm stub drives delivered mean Front = **`88,589 mm³/s` (`+1.72%` vs Stage 1)** and Rear = **`72,200 mm³/s` (`+2.34%` vs Stage 1)**, total **`160,789 mm³/s` (`55.10% / 44.90%`)** — well inside the `±5%` gate.
  - **`Ghost_HeaterBlock` (`Al 6061-T6`, `k = 167 W/(m·K)`, `240 °C`, bare):** **`12.65 W`** mean (`12.41 W` final; per-face: `2.92`, `1.76`, `1.48`, `1.76`, `1.47`, `3.27 W`) — **`-17.8%` vs. V6.3 (`15.38 W`) and `-37.8%` vs. V6.2 (`20.32 W`)!** Analytical conduction (`Bi = 0.0022 ≪ 0.1`): `T_min = 238.1 °C`, `T_mean = 239.1 °C`, `T_max = 240.0 °C`.
  - **`Ghost_Nozzle` (`Brass CuZn37-R350`, `k = 120 W/(m·K)`, `240 °C`):** **`1.64 W`** mean (`1.60 W` cone + `0.04 W` tip) — **`-32.3%` vs. V6.3 (`2.42 W`) and `-46.8%` vs. V6.2 (`3.08 W`)!** Analytical conduction (`Bi = 0.0042 ≪ 0.1`): `T_min = 238.12 °C`, `T_mean = 239.49 °C`, `T_max = 240.0 °C` (`ΔT = 1.88 K` — zero nozzle freeze risk).
  - **Combined Bare Hotend Load:** **`14.29 W` (`35.7%` of `40 W` cartridge → `25.7 W` headroom even without a silicone sock!)**; melt-pool air **`19.66 °C`** (`-7.0 °C` cooler than V6.3, `-11.7 °C` cooler than V6.2); printed PETG duct tips **`17.4–20.6 °C`** (room temperature — zero softening risk).

| V6.5 Probe `(X, Y, Z)` (`mm`) | Stage 1 Front (`-Y`) `|V|` (`m/s`) | Stage 1 Rear (`+Y`) `|V|` (`m/s`) | Stage 1 `P` F / R (`Pa`) | Stage 2 `T` F / R (`°C`) | Comparison vs. V6.3 / V6.2 |
|---|---|---|---|---|---|
| **Heater Block Side `(0, ±10.8, 10.0)`** | **`0.36`** | **`0.30`** | `+0.04 / -0.07` | `43.9 / 49.7` | **`-38%` vs V6.3, `-85%` vs V6.2** (dead calm!) |
| **Heater Block Side `(0, ±10.8, 8.0)`** | **`0.50`** | **`0.52`** | `-0.42 / -0.51` | `51.2 / 35.9` | **`-54%` vs V6.3, `-87%` vs V6.2** |
| **Heater Block Lower Corner `(0, ±10.8, 6.0)`** | **`0.76`** | **`0.70`** | **`+1.38 / +1.23`** | **`23.5 / 21.4`** | **`-36%` speed, `-38%` P vs V6.3 (`-94%` P vs V6.2!)** |
| **Exit Jet Core `(0, ±13.5, 4.8)`** | **`8.17`** (`36.8°`) | **`8.47`** (`36.7°`) | `-4.71 / -2.74` | `19.0 / 19.1` | Mirror-symmetric speed & angle (`vx ≈ -0.1 m/s`) |
| **Under-Block Clear `(0, ±12.0, 4.0)`** | **`6.46`** (`38.4°`) | **`6.82`** (`39.8°`) | `+0.50 / -0.39` | `18.4 / 19.2` | Cleanly dives below `Z = 5.0` block bottom |
| **Under-Block Clear `(0, ±10.0, 3.0)`** | **`5.43`** (`38.3°`) | **`4.73`** (`37.5°`) | `+0.09 / +0.14` | `18.7 / 19.6` | Pure ambient `~19–20 °C` jet core |
| **Nozzle Approach `(0, ±8.0, 1.5)`** | **`4.67`** | **`4.25`** | `-0.80 / -0.59` | **`19.9 / 19.7`** | Clean symmetric approach (`+28%` vs V6.2) |
| **Nozzle Tip Plane `(0, ±5.0, 0.2)`** | **`3.12`** | **`2.86`** | `-0.43 / -0.17` | `19.6 / 21.8` | Ambient `~20 °C` arrival |
| **Nozzle Cone `(0, ±3.0, 0.5)`** | **`1.65`** | **`1.70`** | `-0.05 / -0.39` | `37.5 / 19.4` | Symmetric gentle wrap (`1.64 W` brass loss) |
| **Nozzle Tip Stagnation `(0, 0.0, -0.5)`** | **`1.49`** | — | **`+5.57 Pa`** (`+11.50 @ 0.25mm`) | **`138.7 °C`** | **`+25%` vs V6.2** (lower than V6.3 due to `34.3 mm²` choke) |
| **Melt Pool Center `(0, 0.0, -1.5)`** | **`3.26`** | — | **`+4.14 Pa`** (`+10.44 @ 0.25mm`) | **`19.66 °C`** | **`-7.0 °C` cooler than V6.3, `-11.7 °C` vs V6.2!** |
| **Melt Pool X-Center `(±2.0, 0, -1.5)`** | `vx = -1.46` | `vx = +1.48` | **`+4.68 / +4.62 Pa`** | `19.7 / 22.0` | **Exact `X = 0` bilateral symmetry!** |
| **Melt Pool X-Wing `(±4.0, 0, -1.5)`** | `vx = -1.87` | `vx = +1.85` | **`+1.87 / +1.73 Pa`** | `33.5 / 24.0` | Balanced bilateral outflow |
| **Printed Duct Tips `(0, ±14.2..15.0)`** | — | — | — | **`17.4–20.6 °C`** | Room-temp PETG tips (`50+ °C` HDT margin!) |
| **Above Heater Block Wake `(0, 0.0, 17.0)`** | **`0.06`** | — | `-0.02 Pa` | **`20.25 °C`** | Dead calm; heatsink wake undisturbed |

> **Honest V6.5 Engineering Verdict (Benefits vs. Trade-Off):**
> - **Wins:** V6.5 **100% eliminates V6.3's Front inner-wall pinch leak** (`RSK-07` CLOSED), delivers the **lowest bare hotend heat loss ever measured (`14.29 W` = `35.7%` of 40 W)**, **pure ambient `19.66 °C` melt-pool air**, **dead-calm heater-block sides (`0.30–0.52 m/s`)**, **exact `X = 0` bilateral symmetry (`-1.46 / +1.48 m/s`)**, and a **4-perimeter printable `R = 0.85 mm` bullnose crotch** — making V6.5 **100% ready to print today**.
> - **Trade-Off:** Thinning the exit height to `H_perp = 2.55 mm` (`34.3 mm²` combined normal area — `-18%` vs. V6.3's `41.9 mm²`) increased system backpressure to `~109–112 Pa`, which (a) reduced total delivered flow from V6.3's `250k` to **`157.6k mm³/s` (`0.334 CFM`)** and lowered `0.75 mm` melt-pool stagnation from `+14.98 Pa` to `+4.14 Pa` (`+10.44 Pa` at `0.25 mm`), and (b) pushed plenum static pressure above `Fan_InnerTongue_Slow`'s `78 Pa` stall, leaving the exit split at **`55.25% / 44.75%`** (just outside the `±3%` target). If maximum bridging airflow (`0.50+ CFM` / `15 Pa`) is later desired in a future **V6.6**, simply opening `H_perp` back from `2.55 → 3.0–3.2 mm` (`~42–46 mm²`) while keeping V6.5's sealed walls and `R = 0.85 mm` bullnose will recover V6.3's full flow & stagnation pressure with zero leaks!

### V6.3 Detailed Two-Stage Asymmetric-Blower CFD & `0.25 mm` Thermal CHT Results

- **Stage 1 (`Cooling_Duct_V6_3_CFD.fieldcraft`, `734.9 MB`, `867,328` cells, `0.75 mm`, `t = 0.044 s`, `0.0058%` mass error, `max_mach = 0.1011`):**
  - Twin asymmetric `-X` fan zones sealed inside collar bulkhead (`X ∈ [57.0, 58.5]`), `65/35%` free delivery (`1,321,454 mm³/s = 2.80 CFM` exact total), `135 / 78 Pa` stall → operating point **`250.7k mm³/s` @ `97.7 Pa` (Fast `-Y`, `77.59%`)** vs. **`72.4k mm³/s` @ `69.4 Pa` (Slow `+Y`, `22.41%`)**.
  - Hybrid Offset + Curved Scoop Splitter compressed **`77.6% / 22.4%`** upstream scroll bias to **`54.42% / 45.58%`** at exits (`136.0k / 113.9k mm³/s`, total **`249,832 mm³/s = 0.529 CFM`**), **`12.50 m/s`** global peak, **`29.5° / 32.1°`** downward exit angle, **`X = 0`** dead-center symmetric bilateral splash (`-2.85 / +2.22 m/s` at `X = ±2 mm`).
- **Stage 2 (`Cooling_Duct_V6_3_CHT_Local.fieldcraft`, `1,268.9 MB`, `2,386,944` cells, `0.25 mm`, genuine 20 °C `Air`, `τ_T = 0.5051`, matched `96.6%` to Stage 1 flow):**
  - **`Ghost_HeaterBlock` (`Al 6061-T6`, `240 °C`, bare):** **`15.38 W`** (`-24.3%` vs. V6.2's `20.32 W`; `-39.8%` on `±Y` sides, `-27.1%` on bottom), `T = 237.7–240.0 °C` (`Bi = 0.0026`).
  - **`Ghost_Nozzle` (`Brass CuZn37-R350`):** **`2.42 W`** (`-21.5%` vs. V6.2's `3.08 W`), `T = 237.23–240.0 °C` (`ΔT = 2.77 K`).
  - **Combined bare hotend load:** **`17.79 W` (`44.5%` of `40 W` → `22.2 W` headroom!)**; melt-pool air **`26.64 °C`** (`-4.8 °C` cooler than V6.2); PETG duct tips **`20–23 °C`**.
- **Critical Finding Caught by New `Z = 8 mm` Wireframe Section (`REQ-SIM-06`):**
  1. **Front Inner-Wall Pinch (`REQ-DFAM-02` FAIL at `X ≈ 50–56 mm`):** Front arm's inner wall thins to **`~0.35–0.45 mm`** over `~6 mm` behind the V-crotch (venting `~90–100k mm³/s` through sub-voxel cells in Stage 1 and risking a slicer pinhole). Must thicken to `≥ 1.30 mm` in **V6.3.1** before printing!
  2. **Final `50% / 50%` Split Trim (`REQ-AERO-04`):** Shifting the curved scoop nose another **`~1.5 mm` toward `-Y`** (`Y ≈ -6.5 mm`) while sealing the Front wall pinch will pull the sealed asymmetric split from `~54–57% / 46–43%` cleanly into **`50% / 50% (±3%)`**!

| V6.3 Probe `(X, Y, Z)` (`mm`) | Stage 1 Front (`-Y`) `|V|` (`m/s`) | Stage 1 Rear (`+Y`) `|V|` (`m/s`) | Stage 1 `P` F / R (`Pa`) | Stage 2 `T` F / R (`°C`) | Change vs. V6.2 |
|---|---|---|---|---|---|
| **Heater Block Side `(0, ±10.8, 10.0)`** | **`0.58`** | **`0.48`** | `-0.40 / -0.19` | `40.8 / 46.8` | **`-77%`** slower |
| **Heater Block Side `(0, ±10.8, 8.0)`** | **`1.20`** | **`1.03`** | `-0.61 / -0.35` | `23.1 / 67.3` | **`-71%`** slower |
| **Heater Block Lower Corner `(0, ±10.8, 6.0)`** | **`1.15`** | **`1.13`** | **`+1.95 / +2.28`** | `25.2 / 21.9` | **`-73%` speed, `-90%` P!** |
| **Exit Jet Core `(0, ±13.5, 4.8)`** | **`10.35`** (`29.5°`) | **`7.56`** (`32.1°`) | `+3.15 / -1.66` | `19.1 / 13.6*` | Zero `-X` skew (`vx ≈ +0.4`) |
| **Nozzle Approach `(0, ±8.0, 1.5)`** | **`9.53`** | **`7.67`** | `+1.34 / +0.92` | `23.0 / 21.4` | **`+148%` faster!** |
| **Nozzle Tip Plane `(0, ±5.0, 0.2)`** | **`9.15`** | **`6.72`** | `+2.41 / +4.16` | `18.3 / 20.5` | Ambient `~20 °C` arrival |
| **Nozzle Cone `(0, ±3.0, 0.5)`** | **`6.70`** | **`5.18`** | `+3.57 / +5.11` | `17.2 / 20.4` | Tight cooling wrap |
| **Nozzle Tip Stagnation `(0, 0.0, -0.5)`** | **`0.19`** | — | **`+12.18 Pa`** (`+17.49 @ 0.25mm`) | **`129.8 °C`** | **`+174%` stagnation P!** |
| **Melt Pool Center `(0, 0.0, -1.5)`** | **`2.97`** | — | **`+14.98 Pa`** (`+16.42 @ 0.25mm`) | **`26.64 °C`** | **`+127%` P & `-4.8 °C` cooler!** |
| **Above Heater Block Wake `(0, 0.0, 17.0)`** | **`0.21`** | — | `+0.14 Pa` | **`20.25 °C`** | Heatsink wake undisturbed |

---

## 0.1 Detailed V6.2 Two-Stage CFD & Thermal CHT Verification (`REQ-SIM-03` & `REQ-SIM-04`)

### Why a Two-Stage Zero-Compromise Coupled Solve Was Required
In FieldCraft's D3Q7 thermal LBM solver, genuine 20 °C `Air` (`α = 2.1253 × 10⁻⁵ m²/s`) with a `115 Pa` stall blower (`U_char = 13.82 m/s`) enforces two simultaneous hard invariants: thermal stability `τ_T = 0.5 + 4αΔt/Δx² ≥ 0.505` and compressibility `Ma = √3·U_char·Δt/Δx ≤ 0.30`, which strictly requires `Δx ≤ 0.213 mm` (`28.96M` cells / `8.93 GB` across the full `90 × 78 × 33 mm` box — exceeding the GTX 1050 Ti's `2.15 GB` single-buffer GPU limit). Rather than fudging air thermal conductivity, **V6.2** was solved in two coupled zero-compromise stages using **100% genuine 20 °C `Air`**, **`CuZn37-R350` Brass**, and **`Al 6061-T6` Aluminum**:

1. **Stage 1 — Full-Duct Isothermal CFD (`Cooling_Duct_V6_2_CFD.fieldcraft`, `534.1 MB`):**
   - Domain `X ∈ [-33, +99]`, `Y ∈ [-39, +39]`, `Z ∈ [-3, +30] mm` (`132 × 78 × 33 mm`), **`spacing = 0.75 mm`** → **`805,376` cells** (`711,630` fluid). `z_min = wall` (bed), `z_max = slip`, `±X/±Y = pressure (0 Pa)`.
   - Blower (`REQ-SIM-03`): `-X` fan zone inside collar (`X ∈ [60.1, 62.8]`, `Y ∈ [-16.2, +12.2]`, `Z ∈ [5.3, 24.1]`), 5-point realistic 4020 curve capped at **`2.80 CFM` (`1,321,454 mm³/s`)**: `[(0, 115 Pa), (330k, 94 Pa), (661k, 68 Pa), (991k, 37 Pa), (1,321k, 0 Pa)]`.
   - GPU (`GTX 1050 Ti`), `hrr` + Smagorinsky (`C = 0.18`), `dt = 2.714 µs`, `t = 0.055 s` (`20,268` steps; saved non-stale model `t = 0.042 s`, `15,477` steps), net domain mass error `0.03%`, `max_mach = 0.0776`.
   - **Operating Point & Symmetry:** Plenum `ΔP = 71.9–72.4 Pa`, total delivered duct flow **`379,800 mm³/s` (`0.805 CFM`)** — Front (`-Y`) **`189,614 mm³/s` (`49.92%`)** vs. Rear (`+Y`) **`190,186 mm³/s` (`50.08%`)** (exact within `0.08%`!), global peak speed **`12.38 m/s`**. *(An additional `~224k mm³/s` recirculated across the un-shrouded upper collar step `Z = 22–24 mm` because `Blower_4020_V6_2` was excluded from obstacles to allow free `+X` intake — physically sealed once the real blower nozzle sleeve seats into the collar.)*

2. **Stage 2 — Local Hotend `0.25 mm` 3D Thermal CHT (`Cooling_Duct_V6_2_CHT_Local.fieldcraft`, `556.9 MB`):**
   - Zoomed domain `X ∈ [-10, +16]`, `Y ∈ [-33, +33]`, `Z ∈ [-3, +18] mm` (`26 × 66 × 21 mm`), **`spacing = 0.25 mm`** → **`2,306,304` cells** (`1,910,389` fluid) around `Cooling_Duct_V6_2` elbows/exits, `Ghost_HeaterBlock` (`Al 6061-T6`), and `Ghost_Nozzle` (`CuZn37-R350`).
   - Twin `-X` internal arm drives matched Stage 1 flow to **95.5%** (`Front = 185.9k`, `Rear = 177.0k`, total **`362,888 mm³/s = 0.769 CFM`**).
   - Genuine 20 °C `Air` (`dt = 3.75 µs`, **`τ_thermal = 0.50510 ≥ 0.505`**, `mach_char = 0.227 ≤ 0.30`), `3,000` GPU steps (`t = 0.01125 s`). Because `Al 6061-T6` (`Bi = 0.0035 ≪ 0.1`) and `CuZn37` (`Bi = 0.0079 ≪ 0.1`) are thermally lumped-valid, PID-held `240 °C` hotend surfaces resolve exact 3D convective heat flux on every face, coupled with exact internal conduction profiles (`Al 6061-T6` `k = 167 W/(m·K)` & `CuZn37` `k = 120 W/(m·K)`).

### V6.2 Stage 1 (Flow) & Stage 2 (Thermal CHT) Combined Probe Table

| Zone & Probe `(X, Y, Z)` (`mm`) | Stage 1 Front (`-Y`) `|V|` (`m/s`) | Stage 1 Rear (`+Y`) `|V|` (`m/s`) | Stage 1 `P` (`Pa`) | Stage 2 `T` Front / Rear (`°C`) | Notes |
|---|---|---|---|---|---|
| **Heater Block Side `(0, ±10.8, 10.0)`** | `2.27` (`vz +2.01`) | `2.27` (`vz +2.00`) | `-1.24 / -1.40` | `113.8` / `38.6` | Thin upward thermal eddy along bare block side |
| **Heater Block Side `(0, ±10.8, 8.0)`** | `3.79` (`vz +3.66`) | `3.83` (`vz +3.72`) | `-0.75 / -0.66` | `24.6` / `11.7*` | Grazing shear layer (`*`minor D3Q7 corner undershoot) |
| **Heater Block Lower Corner `(0, ±10.8, 6.0)`** | **`4.20`** | **`4.20`** | `+21.0 / +21.4` | `19.1` / `18.3` | Upper jet edge clips bare block bottom corner (`Z = 5..6`) |
| **Exit Jet Core `(0, ±13.5, 4.8)`** | **`8.89`** | **`8.14`** | `+1.81 / +3.34` | `22.3` / `19.5` | Strong symmetric laminar jets (`vx ≈ -4.0..-4.5 m/s` skew) |
| **Exit Jet Outer `(3.5, ±14.0, 5.2)`** | `6.03` | `5.92` | `+3.40 / +2.81` | `31.5` / `28.0` | Printed duct tips stay cool (`20–25 °C` solid wall) |
| **Nozzle Approach `(0, ±8.0, 1.5)`** | `3.42` | `3.54` | `+0.47 / +0.47` | `19.8` / `23.4` | Clean convergence under heater block |
| **Nozzle Tip Plane `(0, ±5.0, 0.2)`** | `3.10` | `3.91` | `+0.72 / +1.50` | `23.0` / `22.2` | Ambient-cool `22–23 °C` air arriving at nozzle |
| **Nozzle Cone `(0, ±3.0, 0.5)`** | `3.74` | `3.35` | `+2.59 / +2.80` | `20.3` / `33.2` | Wraps brass nozzle cone symmetrically |
| **Nozzle Tip Stagnation `(0, 0.0, -0.5)`** | **`1.07`** | — | **`+4.45 Pa`** | **`136.7 °C`** | Directly `0.5 mm` below `236.5 °C` brass tip |
| **Melt Pool Center `(0, 0.0, -1.5)`** | **`2.73`** | — | **`+6.61 Pa`** | **`31.4 °C`** | **`+11.4 °C`** above ambient at printed layer! |
| **Above Heater Block Wake `(0, 0.0, 17.0)`** | **`0.16`** | — | `+0.59 Pa` | **`20.26 °C`** | Heatsink wake completely undisturbed |

### V6.2 Hotend Thermal Budget (`240 °C` PETG Worst Case, 100% Fan)

| Component & Material (`REQ-SIM-04`) | Convective Heat Loss (Mean) | `T_max` (`°C`) | `T_mean` (`°C`) | `T_min` (`°C`) | Engineering Verdict |
|---|---|---|---|---|---|
| **`Ghost_HeaterBlock` (`Al 6061-T6`, `k = 167 W/(m·K)`, bare)** | **`20.32 W`** (`6.82 W` bot, `7.41 W` ±Y sides, `2.90 W` top, `3.19 W` ±X) | `240.0 °C` | `238.5–240.0 °C` | `237.0 °C` (`Bi = 0.0035`) | Safe on 40 W heater; **silicone sock strongly recommended** (cuts block loss ~60–75%) |
| **`Ghost_Nozzle` (`Brass CuZn37-R350`, `k = 120 W/(m·K)`)** | **`3.08 W`** (`3.02 W` cone + `0.06 W` tip; `h_eff = 190 W/(m²·K)`) | `240.0 °C` | `239.05 °C` | **`236.47 °C`** (`ΔT = 3.53 K`, `Bi = 0.0079`) | Healthy `3.5 K` axial gradient — zero nozzle clogging / freeze-up risk |
| **Combined Hotend Load (Bare Un-Socked)** | **`23.40 W` (`58.5%` of `40 W` cartridge)** | — | — | — | **`16.6 W` headroom** even without a sock (`< 10 W` expected with sock) |
| **V6.2 Printed Duct Tips (`Cooling_Duct_V6_2`)** | — | **`~25 °C`** | **`~20–22 °C`** | `20.0 °C` | **Zero thermal softening risk** even in PETG (`HDT ~70–80 °C`) |

### V6.2 Requirements Verification Traceability Matrix

| Req ID | Verification Method | Measured Evidence (`V6.2`) | Pass / Fail |
|---|---|---|---|
| `KO-01..09` | SolidCraft `inspect.interference` (14 bodies) | **`0` interferences** across Duct, 2-piece Mount, Blower & all 10 `Ghost_*` (`Z_min = 2.95 mm`, `4.29 mm` bare block gap) | **PASS** |
| `KO-10a/b/c` | Stepped Ceiling Coordinate Audit | `Zone A` open (`KO-12` clear), `Zone B` `Z ≤ 49.2 ≤ 50.0 mm`, **`Zone C` `Z_max = 34.37 ≤ 36.50 mm` (`2.13 mm` margin!)** | **PASS** |
| `KO-11` | `Y` Switch Corridor Audit | Carriage bracket `Y ∈ [-10.6, +18.6]`; **trade-off:** outside blower/deck spans `Y ∈ [-16.75, +24.75]` (`+5 mm`/side) at `X = 56..100, Z ≤ 34.37 mm` | **CONDITIONAL (Visual Check)** |
| `KO-12` | `Ghost_PneumaticFitting` Interference Audit | **`0` contact** (`Mount X_min = 21.0 mm`, `15 mm` clear of `Ø12 mm` fitting & PTFE tube) | **PASS** |
| `REQ-AERO-01..02` | Stage 1 CFD + CAD Audit | Smooth `-9.5°` straight-shot entry (no `90°` plenum slam), monotonic convergence → **`12.38 m/s` peak**, `379.8k mm³/s` @ `72.0 Pa` | **PASS** |
| `REQ-AERO-03` | Stage 1 CFD (`X=0`, `Z=1.2`) | Twin jets converge symmetrically on `Y = 0` (`3.1–3.9 m/s` at `±3–5 mm`, `6.61 Pa` at `(0,0,-1.5)`); **trade-off:** peak core skewed `~4–5 mm` toward `-X` | **PASS (with `-X` skew note)** |
| `REQ-AERO-04` | Stage 1 Discrete Arm Integration (`X = 55.875`) | Front **`49.92%`** (`189,614 mm³/s`) vs. Rear **`50.08%`** (`190,186 mm³/s`) — **`0.08%` error!** | **PASS** |
| `REQ-AERO-06` | Per-Segment Angle Audit (`S0 → S7`) | Every single segment **`9.73°–10.45° ≤ 11.0°`** in height, **`0.00°–2.17°`** in width, **`0.00°` outward flare** | **PASS** |
| `REQ-AERO-07` | Stage 1 Velocity + Stage 2 CHT (`240 °C`) | Duct tips stay `20–25 °C`; **trade-off:** upper jet shear edge clips bare block bottom corner (`4.2 m/s` at `Z = 6`, `2.3–3.8 m/s` side wash → `20.3 W` bare-block loss, `58.5%` of 40 W; sock recommended) | **PARTIAL (Safe w/ 40 W; Sock Advised)** |
| `REQ-DFAM-01` | SolidCraft `inspect.overhang.report` (`45°`) | **`0.00 mm²` external overhangs** across ALL 3 printable parts (flat `Z = 2.95 mm` duct + 2-piece flat bolted mount) | **PASS** |
| `REQ-SIM-01` | FieldCraft `mesh.surface.check` (`tol = 0.03`) | **`valid: true`**, `26,850` tris, `1` shell, **`0` reversed facets, `0` sharp defects, `0` warnings** | **PASS** |
| `REQ-SIM-03` | Stage 1 Blower Fan Curve | 4020 P–Q curve strictly capped at **`2.80 CFM` (`1,321,454 mm³/s`)** | **PASS** |
| `REQ-SIM-04` | Stage 2 `0.25 mm` Thermal CHT | Genuine 20 °C `Air` + **`CuZn37-R350`** brass nozzle + **`Al 6061-T6`** `240 °C` heater block (`τ_T = 0.5051`) | **PASS** |
| `REQ-MECH-03` | Structural & Modal FEM (`tet10`) | *Not yet run on V6.2 (planned next if V6.2 geometry is frozen)* | **PENDING** |

---

## 1. Requirements Verification Traceability Matrix (`Cooling_Duct_V3_2`)

| Req ID | Verification Method | Measured Evidence (`Cooling_Duct_V3_2`) | Pass / Fail |
|---|---|---|---|
| `REQ-AERO-01` | FieldCraft 3D GPU CFD (`CFD_4020_V3_2`) | Smooth `G1`-tangent pipes + `R_out = 10.35 mm` elbow: `Q = 442,375 mm³/s` (`0.94 CFM`) @ `91.0 Pa` (**`+23.7%` flow vs. V2.1**), **`11.89 m/s` peak** | **PASS** |
| `REQ-AERO-02` | CAD Area Audit | Constant-area pipes (`127.5 mm²`) → gentle `1.18 : 1` exit contraction (`108.3 mm²`), zero choke | **PASS** |
| `REQ-AERO-03` | FieldCraft CFD Slice (`X = 0`, `Z = 1.2`) | Twin `28°` downward jets converge directly on nozzle tip (`14.52 Pa` impingement at `(0, 0, -0.5)` — **`+146%` vs. V3.1!**) | **PASS** |
| `REQ-AERO-04` | CFD Exit & Approach Probes | Balanced dual-opposed jets (`6.08 / 6.96 m/s` at `±13.5 mm`, `5.71 / 4.31 m/s` at `(0, ±8, 1.5)`) | **PASS** |
| `REQ-AERO-06` | CAD Angle & Run Audit | Height `4.90 → 4.00 mm` over `5.5 mm` = **`9.35° < 11.0°`** (`2.6×` rule); width **`13.8 → 13.8 mm` (`0.0°` lateral flare)** | **PASS** |
| `REQ-AERO-07` | CFD Heater-Block Spill Probes (`|Y| = 10.8`) | Bare heater-block side airspeed **`0.06 – 0.37 m/s`** (`Z = 6..10 mm`, ambient calm — **~90% less spill than V3.1!**) | **PASS** |
| `REQ-MECH-01` | SolidCraft `measure` + `inspect.interference` | `1` closed solid (`10,987 mm³`, **`13.95 g`** PETG, `196` faces), **`0` interferences** across all 11 bodies | **PASS** |
| `REQ-MECH-02` | SolidCraft CAD + Assembly Render | 3-sided U-collar at `X ≥ 36.0 mm`, `R20.35 mm` scroll relief, `V32_Duct3rdEarTab` (`Ø3.5 mm` at `Y = +17.5, Z = +21.5`) | **PASS** |
| `REQ-MECH-03` | FieldCraft Structural + Modal FEM (`tet10`) | `6.2g` CoreXY PETG: **`0.100 MPa`** (SF **`450×`**), **`2.50 µm`** deflection, **1st mode `495.1 Hz`** (`3.3×` above `150 Hz`) | **PASS** |
| `REQ-DFAM-01` | SolidCraft `body.print_face` + BBox Audit | Flat upright `Z_min = 2.950 mm` base across elbow, pipes & `0°→14°→28°` tips; `45°` heel & gusset — **zero supports** | **PASS** |
| `REQ-DFAM-02` | CAD Wall Audit | `1.20 mm` floor, `1.30 mm` pipe walls, `1.40 mm` roof, `1.81 mm` elbow heel (`3–4` solid perimeters) | **PASS** |
| `REQ-DFAM-03` | Keep-Out Clearance Audit | Bed clearance `Z_min = 2.95 mm ≥ 2.80 mm`; outer lip `|Y| = 13.89 mm` (`3.89 mm` gap to bare block + `0` upward hot draft) | **PASS** |
| `REQ-SIM-01` | FieldCraft `mesh.surface.check` (`tol = 0.03`) | **`valid: true`**, `16,836` triangles, `1` shell, **`0` reversed facets, `0` sharp defects, `0` warnings** | **PASS** |
| `REQ-SIM-02` | FieldCraft `mesh.tet.generate` (quadratic) | **`44,425` `tet10` elements (`81,543` nodes, `0` invalid)**, `0` solver warnings | **PASS** |

---

## 2. Seven-Way Engineering A/B Benchmark: V2.0 → V2.1 → V3.1 → V3.2 → V6.2 → V6.3 → V6.5

> **Benchmark Note:** Legacy V2.0–V3.2 used an isothermal `3.67 CFM` curve (and failed `KO-10c`). **V6.2** used a symmetric `≤ 2.80 CFM` curve + `240 °C` CHT. **V6.3** & **V6.5** used the stricter **65/35 asymmetric scroll blower (`REQ-SIM-05`)**, nozzle-perspective ray exits (`REQ-AERO-08`), and calibrated `REQ-SIM-06` cross-sections:

| Metric | V2.0 | V2.1 | V3.1 | V3.2 (`3.67 CFM`) | V6.2 (`2.80` Sym) | V6.3 (`2.80` Asym) | **V6.5 (`2.80` Asym, Sealed)** |
|---|---|---|---|---|---|---|---|
| **`KO-10a/b/c` & `KO-12` Fit** | Fail | Fail | Fail | Fail (`Z=63.5`) | **PASS (`Z=34.37`)** | **PASS (`Z=34.37`)** | **PASS (`Z=34.37`)** |
| **Zero-Support & Sealed Walls** | Duct | Duct | Duct | Duct | **PASS (All 3)** | Pinch leak (`~95k`) | **PASS (0 Leak, R0.85 Bullnose)** |
| **Per-Segment `≤ 11°` Rule** | `~14°` | `~14°` | `23.4°` | `9.35°` (tip) | **`9.7–10.5°` all** | **`3.2–10.4°` all** | **`≤ 10.70°` all 18 segs** |
| **Combined Exit Area** | `~160` | `~145` | `~120` | `108.3 mm²` | `78.1 mm²` | `41.9 mm²` | **`34.3 mm²` (ultra-thin)** |
| **Delivered Flow `Q` @ `ΔP`** | `548k` | `358k` | `523k` | `442k` @ `91 Pa` | `380k` @ `72 Pa` | `250k` @ `98/69 Pa` | **`158k` @ `113/78 Pa`** |
| **Front / Rear Split** | `50/50%` | — | — | `~47/53%` | `49.9/50.1%` *(sym)* | `54.4/45.6%` | **`55.25/44.75%`** *(0 leak)* |
| **Global Peak Jet Speed** | `11.12` | `11.87` | `11.54` | `11.89 m/s` | `12.38 m/s` | **`12.50 m/s`** | **`11.63 m/s`** |
| **Nozzle Approach `(0, ±8, 1.5)`** | `2.86` | `4.11` | `5.96` | `5.01 m/s` | `3.48 m/s` | **`9.53 / 7.67 m/s`** | **`4.67 / 4.25 m/s`** |
| **Heater-Block Corner `(0,±10.8,6)`** | Low | Low | Plumes | `0.34 m/s` | `4.20 m/s` (`+21 Pa`) | `1.14 m/s` (`+2.1 Pa`) | **`0.73 m/s` (`+1.3 Pa`, -94% P!)** |
| **Nozzle Tip Stagnation `(0,0,-0.5)`** | — | — | `5.90` | `14.52 Pa` | `4.45 Pa` | `12.18 Pa` (`17.5`) | **`5.57 Pa`** (`11.50 @ 0.25mm`) |
| **Melt Pool `(0,0,-1.5)`** | — | — | `8.89` | `14.26 Pa` | `6.61 Pa` / `31.4 °C` | **`14.98 Pa`** / `26.6 °C` | `4.14 Pa` (`10.44`) / **`19.7 °C`!** |
| **Bare Hotend Loss (`240 °C` CHT)** | — | — | — | Isothermal | `23.40 W` (`58.5%`) | `17.79 W` (`44.5%`) | **`14.29 W` (`35.7%`, best!)** |

> **Key Engineering Verdict (V3.1 vs. V3.2):**
> Even though V3.1 moved `15%` more raw volumetric flow (`523k` vs. `442k mm³/s`) because of its taller `6.0 mm` pipes, **~25–30% of V3.1's airflow clipped the lower bare heater block (`Z = 5..15 mm`) and escaped upward as wasted plumes**. Applying the **`≤ 11°` laminar convergence rule (`9.35°`)** and the **multi-segment `0° → 14° → 28°` curved downward exit bend** in **V3.2** dropped heater-block airflow to dead calm (`0.06–0.37 m/s`) and **more than doubled (`+146%`) the cooling impingement pressure directly at the nozzle tip (`14.52 Pa` vs. `5.90 Pa`)** while cutting peak structural stress in half (`0.100 MPa`, SF `450×`)!

---

## 3. Detailed V3.2 CFD Verification (`CFD_4020_V3_2`)

### 3.1 Solver Setup
- **Domain:** `X ∈ [-21, +63]`, `Y ∈ [-42, +42]`, `Z ∈ [-3.0, +27.0] mm`, spacing `0.75 mm` (`501,760` cells), Air `20 °C`, GDSTime 4020 P–Q fan zone, obstacles `Cooling_Duct_V3_2`, `Ghost_Nozzle`, `Ghost_HeaterBlock`, `Top_Carriage_Mount`, GPU LBM (GTX 1050 Ti), HRR + Smagorinsky (`C = 0.18`), `dt = 3.5 µs`, `9,143` steps (`t = 0.032 s`), `mach_max = 0.0961`, `within_study_envelope: true`.

### 3.2 V3.2 Velocity & Heater-Block Isolation Probe Table (`t = 0.032 s`)

| Zone & Probe `(X, Y, Z)` (`mm`) | Front (`-Y`) `vx, vy, vz` (`m/s`) | Front `|V|` (`m/s`) | Rear (`+Y`) `vx, vy, vz` (`m/s`) | Rear `|V|` (`m/s`) |
|---|---|---|---|---|
| **Heater Block Side `(0, ±10.8, 10.0)`** | `+0.06, -0.01, -0.00` | **`0.06`** (calm) | `+0.09, -0.01, -0.08` | **`0.11`** (calm) |
| **Heater Block Side `(0, ±10.8, 8.0)`** | `-0.03, +0.08, -0.20` | **`0.22`** (calm) | `-0.02, -0.07, -0.37` | **`0.37`** (calm) |
| **Heater Block Side `(0, ±10.8, 6.0)`** | `+0.08, -0.28, +0.06` | **`0.30`** (calm) | `-0.16, +0.05, -0.34` | **`0.37`** (calm) |
| **Exit Jet Core `(0, ±13.5, 4.8)`** | `+0.20, +5.67, -2.16` | **`6.07`** | `+0.12, -6.52, -2.44` | **`6.96`** |
| **Nozzle Approach `(0, ±8.0, 1.5)`** | `+0.46, +4.74, -3.15` | **`5.71`** | `-0.51, -4.08, -1.29` | **`4.31`** |
| **Nozzle Tip Plane `(0, ±5.0, 0.2)`** | `+0.95, +4.62, -3.14` | **`5.67`** | `+0.06, -2.51, -1.18` | **`2.78`** |
| **Nozzle Cone `(0, ±3.0, 0.5)`** | `+0.49, +2.28, -0.31` | **`2.36`** | `+0.30, -2.77, -1.57` | **`3.20`** |
| **Nozzle Tip `(0, 0.0, -0.5)`** | — | — | `P = 14.52 Pa` (`+146%` vs V3.1!) | **`1.14`** (stagnation core) |
| **Melt Pool `(0, 0.0, -1.5)`** | — | — | `P = 14.26 Pa` (`+60%` vs V3.1!) | **`2.48`** |

- **Visual Evidence:** [V3.2 Side Nozzle Slice X=0](../images/simulations/v3_2/v32_cfd_side_x0.png), [V3.2 Bottom-Up Nozzle Halo Z=1.2](../images/simulations/v3_2/v32_cfd_bottom_z1.png), [V3.2 Top Velocity Slice Z=5](../images/simulations/v3_2/v32_cfd_top_z5.png).

---

## 4. Detailed V3.2 Structural & Modal FEM Verification (`Static_6g` & `Modal_5Modes`)

- **Mesh:** `44,425` quadratic `tet10` elements, `81,543` nodes (`244,629` DOFs), `0` invalid elements, mean Jacobian ratio `0.980`.
- **Material (`PETG_AsPrinted`):** `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`, yield `45 MPa`, computed part mass **`13.95 g`**.
- **Boundary Condition:** Fixed on 3-sided U-collar pocket walls, blower seating shelves, and 3rd-ear M3 bolt bore (`F1:face:6, 7, 202, 207, 208, 213`).
- **Load (`CoreXY_6_2g`):** `[+42,426, +42,426, -9,810] mm/s²` (`6.20g` worst-case CoreXY diagonal acceleration + gravity).

| Result Metric | Value | Notes |
|---|---|---|
| **Max von Mises Stress** | **`0.100 MPa`** (node 45224, pipe-to-elbow root) | **Safety Factor = `450×`** vs. `45 MPa` yield (`95×` vs. conservative `9.5 MPa` Z-bond) |
| **Max Total Deflection** | **`2.50 µm`** (`0.00250 mm`, node 17296, pipe tip) | `0.08%` of `2.95 mm` bed clearance |
| **Force Equilibrium** | Applied `[+0.5920, +0.5920, -0.1369] N` vs. Reaction `[-0.5920, -0.5920, +0.1369] N` | Exact (`< 1e-11` residual) |
| **Natural Frequencies** | Mode 1: **`495.1 Hz`**, Mode 2: **`600.1 Hz`**, Mode 3: **`1,001.5 Hz`**, Mode 4: **`1,233.1 Hz`**, Mode 5: **`1,687.0 Hz`** | **`3.3×` above** `40–150 Hz` CoreXY resonance range |

- **Visual Evidence:** [V3.2 FEM Von Mises Stress](../images/simulations/v3_2/v32_fem_stress.png), [V3.2 FEM Mode 1](../images/simulations/v3_2/v32_fem_mode1.png).

---

## 5. Physical Validation Plan (Post-Print Shop Floor Gate)

1. **Dry Fit & Clearance Audit:** Print `exports/v3_2/Cooling_Duct_V3_2.stl` upright on its flat `Z = 2.95 mm` base (`supports OFF`); verify `~2.95 mm` bed clearance and `~3.9 mm` bare-block clearance.
2. **PID Heater-Block Stability Check:** Heat hotend to `240 °C` with **0% → 100% fan step** and confirm minimal PID duty jump (verifying zero heater-block spill).
3. **Water-Bowl Dimple & Shuriken Overhang Test:** Confirm a tight, centered dimple right below `(0, 0)` and clean 4-quadrant overhangs.
