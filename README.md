# CBotN1 Zero-Support `≤ 11°` 4020 Part-Cooling System (V6.2 → V6.3)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

An **open-source (MIT License), 100% zero-support 3D-printable, CFD- & Thermal-CHT-verified** dual-opposed part-cooling system for the **CBotN1** 3D printer, powered by a single **4020 24 V radial blower** (`≤ 2.80 CFM`, `115 Pa` stall).

**V6.3** upgrades V6.2's gantry-compliant zero-support architecture (`KO-10a/b/c` & `KO-12`, `≤ 11°` per segment) with **thinned `41.9 mm²` high-pressure nozzle-perspective ray exits (`0° → 12.5° → 25.9°`, aligned purely along `±Y` at `X = 0`)** and a **Hybrid Offset + Curved Airfoil Scoop Splitter** tested under a realistic **65/35 asymmetric radial-blower profile (`REQ-SIM-05`)**. Result vs. V6.2: **`+174%` nozzle-tip stagnation pressure (`+12.18 Pa`)**, **`+127%` melt-pool pressure (`+14.98 Pa` — beating legacy V3.2 @ `3.67 CFM` while using only `≤ 2.80 CFM`!)**, **`+148%` nozzle approach speed (`9.53 / 7.67 m/s`)**, **`-90%` heater-block corner impingement**, **`-24.0%` bare hotend heat loss (`17.79 W` = `44.5%` of 40 W)**, **`26.64 °C`** melt-pool air, and **zero `-X` skew**! *(Note: V6.3's new `Z = 8 mm` internal wireframe view caught a `~0.35–0.45 mm` Front inner-wall pinch at `X ≈ 50–56 mm` — hold printing V6.3 until V6.3.1 thickens that wall to `≥ 1.3 mm` and trims the asymmetric split from `54.4/45.6%` to `50/50%`!)*

| V6.3 `X = 0` Wireframe Cross-Section (`0–12 m/s`) | V6.3 `0.25 mm` Thermal CHT (`240 °C` Al Block + Brass Nozzle) |
|---|---|
| ![V6.3 X=0 Wireframe Velocity](images/simulations/v63_cfd_section_x0_wire.png) | ![V6.3 Thermal CHT X=0](images/simulations/v63_cfd_temp_x0.png) |

| V6.3 `Z = 8 mm` Internal Arm & Curved Scoop Section | V6.3 `Z = 1.2 mm` Nozzle Halo (Zero `-X` Skew!) |
|---|---|
| ![V6.3 Z=8 Internal Section](images/simulations/v63_cfd_section_z8_wire.png) | ![V6.3 Bottom-Up Halo](images/simulations/v63_cfd_bottom_z1.png) |

---

## What Changed: V3.2 → V6.2 Evolution

Real-printer gantry checks after V3.2 uncovered physical keep-outs that required a ground-up architectural rethink:

1. **V4 *(Suppressed CAD)*:** Tested raising the vertical 4020 `+12 mm` to soften the 90° bend; invalidated by newly measured carriage top-ceiling (`KO-10`) and endstop switch corridor (`KO-11`).
2. **V5 *(Pre-CFD Export, [`exports/v5/`](exports/v5/))*:** Rotated the 4020 `90°` sideways (`-X` straight-in outlet) to eliminate the 90° plenum slam and pass `KO-11`, **but** failed the newly measured **`KO-10c` far-side ceiling** (`Z ≤ 36.5 mm` beyond `X = 43.4 mm`, `8.5 mm` below carriage top).
3. **V6-A & V6-B *(Drafts, [`exports/v6_a/`](exports/v6_a/), [`exports/v6_b/`](exports/v6_b/))*:** Modeled **`Ghost_PneumaticFitting` (`KO-12`)** rising `13 mm` above the carriage top (precluding a blower directly on top of the carriage) and designed two `Z ≤ 36.5 mm` outside-mounted candidates (`-12°` nose-down V6-A vs. `0°` horizontal V6-B). User selected V6-A, but DfAM audit flagged `356–2,226 mm²` of support-needing overhangs.
4. **V6.1 *(Pre-CFD Export, [`exports/v6_1/`](exports/v6_1/))*:** Split the mount into a **2-piece flat-printing bolted assembly** and locked the duct onto a dead-flat `Z = 2.95 mm` base with a `45°` gabled internal roof (`0.00 mm²` external overhangs). However, geometric audit caught `12.6°–20.1°` height drops and a `14.9°` outward lateral flare violating `REQ-AERO-06`.
5. **V6.2 *(Verified Release, [`exports/v6_2/`](exports/v6_2/))*:** Tilted the 4020 to **`-9.5°` nose-down** (`O = [60.0, 0, 5.0]`), extending the internal run to `62.3+ mm` so **every single duct segment (`S0 → S7`) obeys `9.73°–10.45° ≤ 11.0°`** with **`0°` outward flare**, **`0.00 mm²` external overhangs**, and **`2.13 mm` ceiling margin** under `KO-10c` (`Z_max = 34.37 ≤ 36.50 mm`).
6. **V6.3 *(Current CFD & CHT Verified — Polish Pinch in V6.3.1, [`exports/v6_3/`](exports/v6_3/))*:** Thinned exits `-46%` to **`41.9 mm²`**, built full **`7.0 mm` curved `0° → 12.5° → 25.9°` nozzle-perspective throats aligned purely along `±Y` at `X = 0`**, and added a **Hybrid Offset + Curved Airfoil Scoop Splitter** (`38% / 62%` bore) stress-tested under a severe **65/35 asymmetric scroll blower (`REQ-SIM-05`)** with calibrated colorbar legends (`REQ-SIM-06`). Eliminated `-X` skew, cut bare heater-block corner pressure by **`-90%`** & bare hotend loss by **`-24%` (`17.79 W`)**, and boosted melt-pool pressure **`+127%` (`+14.98 Pa`)**. Caught a `~0.35–0.45 mm` Front inner-wall pinch at `X ≈ 50–56 mm` in the new `Z = 8 mm` section — queued for quick **V6.3.1** wall thickening + `-1.5 mm` scoop trim to hit `50/50%` before printing!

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

## Six-Way Engineering Evolution & Verification Matrix

> **Methodology Note:** Legacy V2.0–V3.2 ran isothermally at `3.67 CFM` (and failed `KO-10c`). **V6.2** used a symmetric `≤ 2.80 CFM` curve + `240 °C` CHT. **V6.3** added the stricter **65/35 asymmetric scroll blower (`REQ-SIM-05`)**, thinned **`41.9 mm²`** nozzle-perspective ray exits (`REQ-AERO-08`), and calibrated `REQ-SIM-06` cross-sections.

| Metric | V2.0 | V2.1 | V3.1 | V3.2 (`3.67 CFM`) | V6.2 (`2.80 CFM` Sym) | **V6.3 (`2.80 CFM` 65/35 Asym)** |
|---|---|---|---|---|---|---|
| **`KO-10a/b/c` & `KO-12` Fit** | Fail | Fail | Fail | Fail (`Z=63.5`) | **PASS (`Z=34.37`)** | **PASS (`Z=34.37`)** |
| **Zero-Support (All Parts)** | Duct | Duct | Duct | Duct | **PASS (All 3)** | **PASS** *(pinch fix in V6.3.1)* |
| **Per-Segment `≤ 11°` Rule** | `~14°` | `~14°` | `23.4°` | `9.35°` (tip) | **`9.7–10.5°` all** | **`3.2–10.4°` all** |
| **Combined Exit Area** | `~160` | `~145` | `~120` | `108.3 mm²` | `78.1 mm²` | **`41.9 mm²` (high-P)** |
| **Delivered Flow `Q` @ `ΔP`** | `548k` | `358k` | `523k` | `442k` @ `91 Pa` | `380k` @ `72 Pa` | **`250k` @ `97.7/69.4 Pa`** |
| **Front / Rear Split** | `50/50%` | — | — | `~47/53%` | `49.9/50.1%` *(sym)* | **`54.4/45.6%`** *(from 77.6/22.4%!)* |
| **Global Peak Jet Speed** | `11.12` | `11.87` | `11.54` | `11.89 m/s` | `12.38 m/s` | **`12.50 m/s` (highest!)** |
| **Nozzle Approach `(0, ±8, 1.5)`** | `2.86` | `4.11` | `5.96` | `5.01 m/s` | `3.48 m/s` | **`9.53 / 7.67 m/s` (+148%!)** |
| **Heater-Block Corner `(0,±10.8,6)`** | Low | Low | Plumes | `0.34 m/s` | `4.20 m/s` (`+21 Pa`) | **`1.14 m/s` (`+2.1 Pa`, -90% P!)** |
| **Nozzle Tip Stagnation `(0,0,-0.5)`** | — | — | `5.90` | `14.52 Pa` | `4.45 Pa` | **`12.18 Pa`** (`17.49 @ 0.25mm`) |
| **Melt Pool `(0,0,-1.5)`** | — | — | `8.89` | `14.26 Pa` | `6.61 Pa` / `31.4 °C` | **`14.98 Pa` (+127%!) / `26.6 °C`** |
| **Bare Hotend Loss (`240 °C` CHT)** | — | — | — | Isothermal | `23.40 W` (`58.5%`) | **`17.79 W` (`44.5%`, -24%!)** |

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
