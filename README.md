# CBotN1 Zero-Support `≤ 11°` 4020 Part-Cooling System (V6.2)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

An **open-source (MIT License), 100% zero-support 3D-printable, CFD- & Thermal-CHT-verified** dual-opposed part-cooling system for the **CBotN1** 3D printer, powered by a single **4020 24 V radial blower** (`≤ 2.80 CFM`, `115 Pa` stall).

**V6.2** re-engineers the entire mount and duct around CBotN1's real gantry clearance envelope (**`KO-10a/b/c` stepped ceiling** + **`KO-12` Bowden pneumatic fitting**), enforcing **100% support-free DfAM (`0.00 mm²` external overhangs across all 3 printable parts)** and strict **per-segment `≤ 11.0°` laminar convergence (`9.73°–10.45°` across every single duct segment, `0°` outward flare)**. Verified under a zero-compromise **two-stage GPU FieldCraft CFD + `0.25 mm` `240 °C` Brass (`CuZn37-R350`) / Aluminum (`Al 6061-T6`) Conjugate Heat Transfer (CHT)** simulation capped at the actual **`≤ 2.80 CFM`** fan curve.

| V6.2 Assembly & 2-Piece Flat-Print Mount | V6.2 Side XZ (`≤ 11°` Taper, Flat Base & `KO-10c` Margin) |
|---|---|
| ![V6.2 Isometric CAD](images/simulations/v62_cad_iso.png) | ![V6.2 Side XZ CAD](images/simulations/v62_cad_side_xz.png) |

| V6.2 Velocity Field (`X = 0`, `≤ 2.80 CFM`) | V6.2 `0.25 mm` Thermal CHT (`240 °C` Al Block + Brass Nozzle) |
|---|---|
| ![V6.2 CFD Velocity X=0](images/simulations/v62_cfd_side_x0.png) | ![V6.2 Thermal CHT X=0](images/simulations/v62_cfd_temp_x0.png) |

---

## What Changed: V3.2 → V6.2 Evolution

Real-printer gantry checks after V3.2 uncovered physical keep-outs that required a ground-up architectural rethink:

1. **V4 *(Suppressed CAD)*:** Tested raising the vertical 4020 `+12 mm` to soften the 90° bend; invalidated by newly measured carriage top-ceiling (`KO-10`) and endstop switch corridor (`KO-11`).
2. **V5 *(Pre-CFD Export, [`exports/v5/`](exports/v5/))*:** Rotated the 4020 `90°` sideways (`-X` straight-in outlet) to eliminate the 90° plenum slam and pass `KO-11`, **but** failed the newly measured **`KO-10c` far-side ceiling** (`Z ≤ 36.5 mm` beyond `X = 43.4 mm`, `8.5 mm` below carriage top).
3. **V6-A & V6-B *(Drafts, [`exports/v6_a/`](exports/v6_a/), [`exports/v6_b/`](exports/v6_b/))*:** Modeled **`Ghost_PneumaticFitting` (`KO-12`)** rising `13 mm` above the carriage top (precluding a blower directly on top of the carriage) and designed two `Z ≤ 36.5 mm` outside-mounted candidates (`-12°` nose-down V6-A vs. `0°` horizontal V6-B). User selected V6-A, but DfAM audit flagged `356–2,226 mm²` of support-needing overhangs.
4. **V6.1 *(Pre-CFD Export, [`exports/v6_1/`](exports/v6_1/))*:** Split the mount into a **2-piece flat-printing bolted assembly** and locked the duct onto a dead-flat `Z = 2.95 mm` base with a `45°` gabled internal roof (`0.00 mm²` external overhangs). However, geometric audit caught `12.6°–20.1°` height drops and a `14.9°` outward lateral flare violating `REQ-AERO-06`.
5. **V6.2 *(Current Verified Release, [`exports/v6_2/`](exports/v6_2/))*:** Tilted the 4020 to **`-9.5°` nose-down** (`O = [60.0, 0, 5.0]`), extending the internal run to `62.3+ mm` so **every single duct segment (`S0 → S7`) obeys `9.73°–10.45° ≤ 11.0°`** with **`0°` outward flare**, **`0.00 mm²` external overhangs** across all 3 parts, **`2.13 mm` ceiling margin** under `KO-10c` (`Z_max = 34.37 ≤ 36.50 mm`), and full **`≤ 2.80 CFM` CFD + `0.25 mm` `240 °C` Brass/Aluminum CHT** verification.

---

## Key New Benefits (V6.2)

- **Fits the Real CBotN1 Gantry (`KO-10a/b/c` & `KO-12` Compliant):** Clears the `8.5 mm` stepped ceiling drop past `X = 43.4 mm` with **`2.13 mm` margin** (`Z_max = 34.37 ≤ 36.50 mm`) and leaves the entire carriage top deck + Bowden pneumatic fitting (`Ghost_PneumaticFitting`) 100% open.
- **100% Zero-Support Printability Across ALL 3 Parts (`REQ-DFAM-01`):** Every printable part (`Cooling_Duct_V6_2`, `Mount_CarriageBracket_V6_2`, `Mount_BlowerDeck_V6_2`) is pre-oriented flat on a tagged `body.print_face` with **`0.00 mm²` external overhangs** (`45°` SolidCraft overhang audit), eliminating support scarring inside airflow channels and mount faces.
- **Strictly `≤ 11°` Per-Segment Convergence (`REQ-AERO-06`):** Unlike V3.2 (which applied `≤ 11°` only at the final tip) or V6.1 (which reached `20.1°`), **every segment from blower collar `S0` to nozzle exit `S7`** converges at **`9.73°–10.45°`** with **`0.00°` outward flare** and **no 90° plenum slam**.
- **Near-Perfect Front/Rear Balance (`49.92% / 50.08%`):** Discrete arm integration confirms symmetrical delivery within **`0.08%`** of ideal 50/50 split (`189.6k` vs. `190.2k mm³/s`).
- **Highest Peak Jet Velocity Even Under the Stricter `2.80 CFM` Cap:** Hits **`12.38 m/s` peak jet speed** (beating legacy V3.2's `11.89 m/s` despite V6.2's `-24%` lower `2.80 CFM` blower cap!).
- **First Material-Accurate `0.25 mm` Thermal CHT Verification (`REQ-SIM-04`):** Directly couples genuine 20 °C `Air` with **`CuZn37-R350` Brass (`k = 120 W/(m·K)`)** on the nozzle and **`Al 6061-T6` (`k = 167 W/(m·K)`)** on the `240 °C` PETG heater block — proving:
  - Printed duct tips stay at **`20–25 °C`** (zero PETG softening risk).
  - Melt-pool air (`Z = -1.5 mm`) is sheared down to **`31.4 °C`** (`+11.4 °C` above ambient).
  - Brass nozzle holds a healthy **`3.53 K`** axial gradient (`240.0 → 236.47 °C`) with zero clog/freeze risk.
  - Bare un-socked hotend loss is **`23.40 W` (`58.5%` of a `40 W` cartridge)** — `16.6 W` headroom with zero thermal runaway risk.
- **Standardized Versioned Exports & Pre-CFD Printability Gate:** Every revision (`v1/` through `v6_2/`) has its own folder in [`exports/`](exports/README.md) with pre-oriented `.stl`, `.3mf`, and `.step` files checked before simulation.

---

## Honest Drawbacks, Known Trade-offs & Future V6.3 Opportunities

1. **`~4–5 mm` `-X` Forward Skew of Colliding Jets:** Because V6.2's swept arms impart `-4.0 to -4.5 m/s` of `-X` momentum alongside `±6.7–7.3 m/s` inward `Y` momentum (`~31°` forward skew), the colliding velocity peak at `Z = 1.2 mm` lands `~4–5 mm` toward `-X` of `(0, 0)` (see `v62_cfd_bottom_z1.png`). The nozzle tip still receives symmetric `3.1–3.9 m/s` approach airflow and `31.4 °C` melt-pool cooling, but nozzle-tip stagnation pressure (`4.45 Pa` / `6.61 Pa` melt pool at `2.80 CFM`) is lower than V3.2's dead-centered `14.5 Pa` (`3.67 CFM`). *Future V6.3 fix:* shift exit centers `+2–3 mm` in `+X` or add mild `+X` exit bias.
2. **Lower Heater-Block Corner Grazing (`20.32 W` Bare-Block Loss — Silicone Sock Advised):** The very upper shear edge of both jets clips the lower `±Y` corners of the bare heater block (`4.20 m/s` at `Z = 6.0 mm`, peeling a `2.27–3.83 m/s` thin boundary wash up the bare sides — higher than V3.2's `0.06–0.37 m/s`). While `23.40 W` total (`58.5%` of 40 W) is thermally safe even bare, **installing a standard silicone heater-block sock is strongly recommended** to cut bare-block heat loss by ~60–75% (`< 10 W` total).
3. **Outside Blower `Y` Width (`Y ∈ [-16.75, +24.75 mm]`) Below `Z = 34.4 mm`:** While `Mount_CarriageBracket_V6_2` stays strictly inside `KO-11` (`Y ∈ [-10.6, +18.6]`), the `40 × 40 mm` blower and `Mount_BlowerDeck_V6_2` extend `+5 mm`/side past the carriage `Y` walls out at `X = 56..100 mm` (below `KO-10c` `Z = 36.5 mm`). Verify physical `X`/`Y` endstop-switch clearance during dry fit.
4. **Collar Seal Fit Matters (`~0.47 CFM` Recirculation When Un-Shrouded):** Stage 1 CFD omitted `Blower_4020_V6_2` from obstacles to allow free `+X` intake, showing `~224k mm³/s` recirculating across the upper `Z = 21.3–24.1 mm` collar step (`380k mm³/s` delivered vs. `604k mm³/s` fan zone). Seating the real blower nozzle snugly in the collar (with an optional thin Kapton/foam gasket) should recover extra flow toward `~1.0+ CFM`.
5. **Slightly Higher Total Print Mass & Bolted Assembly:** Moving to a 2-piece flat-printing bolted mount (`6.36 g` bracket + `11.10 g` deck + `13.56 g` duct = **`31.02 g`** PETG total vs. V3.2's `25.35 g`) adds `5.67 g` and `2×` M3 lap-joint fasteners in exchange for 100% zero-support printing and `KO-10c` clearance.
6. **V6.2 Structural/Modal `tet10` FEM Pending:** Only CFD + CHT have been run on V6.2 so far (V3.2 passed `6.2g` FEM at SF `450×` and `495.1 Hz`). Run V6.2 `tet10` FEM if validating for extreme `> 6g` CoreXY accelerations.

---

## Five-Way Engineering Evolution & Verification Matrix

> **Methodology Note:** Legacy V2.0–V3.2 benchmarks were simulated **isothermally** on a **`3.67 CFM`** GDSTime blower curve (and failed the later-discovered `KO-10c` stepped ceiling). **V6.2** was verified under the realistic **`≤ 2.80 CFM` (`REQ-SIM-03`)** cap plus **`0.25 mm` `240 °C` Brass/Aluminum CHT (`REQ-SIM-04`)**.

| Metric | V2.0 (Unvaned Box) | V2.1 (Vaned Chute) | V3.1 (Roof-Ramp) | V3.2 (Legacy Baseline) | **V6.2 (Current Verified Release)** |
|---|---|---|---|---|---|
| **`KO-10a/b/c` & `KO-12` Fit** | Fails `KO-10c` | Fails `KO-10c` | Fails `KO-10c` | Fails `KO-10c` (`Z = 63.5`) | **PASS (`Z_max = 34.37 ≤ 36.5` in `Zone C`)** |
| **100% Zero-Support (All Parts)** | Duct only | Duct only | Duct only | Duct only | **PASS (`0.00 mm²` ext. overhang on ALL 3 parts)** |
| **Duct Mass / Total Printed PETG** | `16.09 g` / `27.5 g` | `16.05 g` / `27.5 g` | `13.64 g` / `25.0 g` | `13.95 g` / `25.4 g` | **`13.56 g`** duct / **`31.02 g`** total (3 parts) |
| **Per-Segment `≤ 11°` Rule** | `~14°` | `~14°` | `23.4°` (fail) | `9.35°` (tip only) | **`9.73°–10.45°` EVERY segment (`0°` flare!)** |
| **CFD Fan Curve Ceiling** | `3.67 CFM` | `3.67 CFM` | `3.67 CFM` | `3.67 CFM` | **`2.80 CFM` (`REQ-SIM-03`, -24% input)** |
| **Delivered Flow `Q` @ `ΔP`** | `548k` @ `85.2 Pa` | `358k` @ `95.6 Pa` | `523k` @ `86.6 Pa` | `442k` @ `91.0 Pa` | **`380k mm³/s` (`0.805 CFM`) @ `72.0 Pa`** |
| **Front / Rear Balance** | `50.2 / 49.8%` | — | — | `~47 / 53%` | **`49.92% / 50.08%` (`0.08%` error!)** |
| **Global Peak Jet Speed** | `11.12 m/s` | `11.87 m/s` | `11.54 m/s` | `11.89 m/s` | **`12.38 m/s` (highest even at `2.8 CFM`!)** |
| **Heater-Block Side Wash (`Z=6..10`)** | Low | Low | Upward plumes | **`0.06–0.37 m/s`** | `2.27–4.20 m/s` *(corner graze; sock advised)* |
| **Melt-Pool `(0, 0, -1.5)`** | — | — | `8.89 Pa` / `2.58 m/s` | **`14.26 Pa`** / `2.48 m/s` | **`6.61 Pa`** / **`2.73 m/s`** (`~4–5 mm` `-X` skew) |
| **Thermal CHT (`240 °C` Al/Brass)** | Isothermal | Isothermal | Isothermal | Isothermal | **`23.40 W` bare (`58.5%` 40 W); tips `20–25 °C`; melt pool `31.4 °C`** |
| **6.2g Structural / Modal FEM** | `0.048 MPa` / `965 Hz` | `0.043 MPa` / `984 Hz` | `0.216 MPa` / `572 Hz` | **`0.100 MPa` / `495 Hz`** | *Pending (optional next step)* |

---

## V6.2 Two-Stage CFD & `0.25 mm` Thermal CHT Gallery

To satisfy FieldCraft's D3Q7 thermal LBM grid-Péclet invariant (`τ_T ≥ 0.505` with genuine 20 °C `Air`) without fudging transport properties, V6.2 ran in **two coupled zero-compromise GPU stages** on an NVIDIA GTX 1050 Ti:
- **Stage 1 (`simulations/Cooling_Duct_V6_2_CFD.fieldcraft`, `805,376` cells, `0.75 mm`):** Full duct + `≤ 2.80 CFM` 4020 P–Q blower (`t = 0.055 s`, `0.03%` mass error).
- **Stage 2 (`simulations/Cooling_Duct_V6_2_CHT_Local.fieldcraft`, `2,306,304` cells, `0.25 mm`):** Zoomed hotend + duct exits matched **95.5%** to Stage 1 flow (`362.9k mm³/s`), genuine 20 °C `Air` (`τ_T = 0.5051`), **`Al 6061-T6`** `240 °C` heater block (`20.32 W` loss, `Bi = 0.0035`), and **`CuZn37-R350`** brass nozzle (`3.08 W` loss, `240.0 → 236.47 °C`).

| Bottom-Up Nozzle Cooling Halo (`Z = 1.2 mm`) | Top-Down `≤ 11°` Arm Discharge (`Z = 5.0 mm`) |
|---|---|
| ![V6.2 Bottom-Up Nozzle Halo](images/simulations/v62_cfd_bottom_z1.png) | ![V6.2 Top Velocity Slice](images/simulations/v62_cfd_top_z5.png) |
| *Mirror-symmetric twin orange-red cooling lobes (`49.92/50.08%`) converging dead-center on `Y = 0`, showing the honest `~4–5 mm` `-X` momentum skew.* | *Clean `≤ 11°` laminar acceleration past both sides of the heater block with zero internal vanes and dead-flat `Z = 2.95 mm` print base.* |

---

## Repository Structure

```text
CBotN1/
├── LICENSE                                          # MIT Open-Source License
├── README.md                                        # V6.2 overview, tradeoffs, 5-way matrix & build guide
├── Toolhead redesign.sc                             # Master parametric SolidCraft CAD (V1–V6.1 suppressed; V6.2 active)
├── docs/                                            # SEPM Engineering Documentation Suite
│   ├── 01_SRS_Requirements.md                       # Requirements (KO-01..KO-12, REQ-AERO-06/07, REQ-DFAM-01, REQ-SIM-03/04)
│   ├── 02_SDD_System_Design.md                      # System Design Document (V3.2 baseline & V6.2 zero-support ≤ 11° redesign)
│   ├── 03_VVP_Verification_and_Validation.md        # Full VVP report: V6.2 Stage 1/2 CFD & CHT probes + 5-way matrix
│   ├── 04_PMP_Project_Log_and_Build_Guide.md        # V1→V6.2 revision log, risk register, V6.2 BOM & print settings
│   └── archive/                                     # Original V1/V2 draft specs & legacy OpenSCAD model
├── exports/                                         # Versioned STL/3MF & neutral STEP CAD exports (see exports/README.md)
│   ├── README.md                                    # Master export index & pre-CFD slicer printability gate
│   ├── v6_2/                                        # ACTIVE V6.2: Zero-Support + ≤ 11° + 2.8 CFM & 240 °C CHT Verified
│   │   ├── CBotN1_All_Printable_Parts_V6_2.3mf      # Combined plate — ALL 3 parts laid flat on bed (0 supports!)
│   │   ├── Cooling_Duct_V6_2.stl / .step            # V6.2 duct (13.56 g PETG, flat Z = 2.95 mm base)
│   │   ├── Mount_CarriageBracket_V6_2.stl / .step   # V6.2 carriage bracket (6.36 g PETG, flat on -Y)
│   │   ├── Mount_BlowerDeck_V6_2.stl / .step        # V6.2 blower deck (11.10 g PETG, flat w = 19.3, flush M3 nut pockets)
│   │   ├── CBotN1_Printable_Assembly_V6_2.step      # Complete V6.2 printable assembly STEP
│   │   └── Cooling_Duct_V6_2_CFD_Scene.step         # V6.2 full scene STEP used in FieldCraft CFD/CHT
│   ├── v6_1/                                        # V6.1 zero-support pre-11° archive
│   ├── v6_a/ & v6_b/                                # V6-A (-12°) & V6-B (0°) initial KO-10c candidates
│   ├── v5/                                          # V5 sideways 4020 (superseded by KO-10c)
│   ├── v3_2/                                        # Legacy V3.2 CFD & FEM verified baseline (vertical 4020)
│   ├── v3_1/, v2/, v1/                              # Archived earlier duct iterations
│   └── shared/                                      # Cross-version Fit_Check_Coupon.stl / .step
├── simulations/                                     # FieldCraft CFD/CHT/FEM files (ignored by Git >100 MB)
│   ├── README.md                                    # Simulation inventory & REQ-SIM-03/04 reproduction standards
│   ├── Cooling_Duct_V6_2_CFD.fieldcraft             # V6.2 Stage 1 full-duct 0.75 mm GPU CFD (local, 534 MB)
│   ├── Cooling_Duct_V6_2_CHT_Local.fieldcraft       # V6.2 Stage 2 local 0.25 mm 240 °C Brass/Al CHT (local, 557 MB)
│   └── Cooling_Duct_V3_2_CFD/FEM.fieldcraft         # Legacy V3.2 CFD & 6.2g tet10 FEM (local)
└── images/
    ├── simulations/                                 # V2–V6.2 CAD, CFD, Thermal CHT & FEM renders
    └── reference/                                   # Calibration photos, KO-10 envelope maps & aero rule diagrams
```

---

## Quick-Start: Printing & Assembly (V6.2 — Zero Supports)

1. **Slice & Print [`exports/v6_2/CBotN1_All_Printable_Parts_V6_2.3mf`](exports/v6_2/CBotN1_All_Printable_Parts_V6_2.3mf)** *(or individual STLs in `exports/v6_2/`)*:
   - **Material:** Glossy PETG (minimum — CHT proves tips stay `20–25 °C`), ABS, or ASA.
   - **Orientation:** All 3 parts are **pre-laid flat on their tagged `body.print_face`** — set **Supports: OFF** (`0.00 mm²` external overhangs; internal `45°` gable roof bridges only `3.1–4.1 mm`).
   - **Settings:** `0.40 mm` nozzle, **`0.16 mm` layer height**, **4 perimeters**, `20–25%` gyroid infill, `30–50%` bridge cooling for PETG.
2. **Hardware BOM:**
   - `1×` 4020 24 V Radial Blower (`28 × 19 mm` outlet, 3 mounting ears)
   - `1×` Silicone Heater-Block Sock *(strongly recommended — cuts bare-block convective loss by ~60–75%)*
   - `2×` M3×10 mm SHCS (`Mount_CarriageBracket_V6_2` → carriage top)
   - `2×` M3×10 mm SHCS + `2×` M3 hex nuts (`Mount_CarriageBracket_V6_2` ↔ `Mount_BlowerDeck_V6_2` lap joint)
   - `3×` M3×25 mm SHCS + `3×` M3 hex nuts (4020 blower ears into `3×` flush top hex nut pockets on `Mount_BlowerDeck_V6_2`; lower ear also locks `Cooling_Duct_V6_2` 3rd-ear tab)
3. **Dry-Fit Check:** Seat the 4020 outlet snugly into the collar (optional thin Kapton/foam strip to prevent upper-step leakage), tighten the 3rd-ear bolt, and verify `~2.95 mm` nozzle-to-bed clearance and `X`/`Y` endstop clearance before homing.

---

## Documentation Index (SEPM)

- **[01 — System Requirements Specification (SRS)](docs/01_SRS_Requirements.md):** Full keep-outs (`KO-01..KO-12`), aerodynamic rules (`REQ-AERO-01..07`), zero-support DfAM (`REQ-DFAM-01`), `≤ 2.80 CFM` fan cap (`REQ-SIM-03`), and Brass/Aluminum CHT (`REQ-SIM-04`).
- **[02 — System Design Document (SDD)](docs/02_SDD_System_Design.md):** V3.2 baseline & V6.2 `-9.5°` zero-support 3-part geometry, `≤ 11°` math, and SolidCraft feature tree.
- **[03 — Verification & Validation Report (VVP)](docs/03_VVP_Verification_and_Validation.md):** Complete V6.2 two-stage CFD + `0.25 mm` CHT probe tables, thermal power budget, traceability matrix, and 5-way benchmark.
- **[04 — Project Management Plan & Build Guide (PMP)](docs/04_PMP_Project_Log_and_Build_Guide.md):** V1→V6.2 revision log, risk register, V6.2 BOM, and zero-support slicing/assembly guide.

---

## License

This project — including all parametric CAD models, print exports (`.stl`, `.3mf`, `.step`), simulation documentation, and renders — is **open source** and released under the **[MIT License](LICENSE)**. You are free to use, print, modify, and redistribute it with attribution.
