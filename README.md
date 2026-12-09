# CBotN1 Zero-Support `≤ 11°` 4020 Part-Cooling System (V6.5 Verified)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

An **open-source (MIT License), 100% zero-support 3D-printable, CFD- & Thermal-CHT-verified** dual-opposed part-cooling system for the **CBotN1** 3D printer, powered by a single **4020 24 V radial blower** (`≤ 2.80 CFM`, `115 Pa` stall).

**V6.5** is the **sealed-wall, print-ready culmination** of the V6 zero-support architecture (`KO-10a/b/c` & `KO-12`, `≤ 10.7°` per segment across all 18 segments). Building on V6.3's asymmetric-blower CFD findings, V6.5 seals the V-crotch with uniform `1.50 mm` walls (**ZERO wall-pinch leak**, closing `RSK-07`), replaces the sharp splitter tip with a **4-perimeter printable `R = 0.85 mm` (`Ø1.70 mm`) bullnose crotch**, tightens the U-turns to `R = 6.8 mm` (`5.2 mm` slimmer), and aims thin **`H_perp = 2.55 mm` (`34.3 mm²`) 8-pt rounded `26.5°` throats** strictly along `±Y` at `X = 0`. Two-stage zero-compromise GPU CFD & `0.25 mm` `240 °C` Brass/Al CHT confirms: **lowest bare hotend heat loss ever measured (`14.29 W` = `35.7%` of `40 W`, `-19.7%` vs V6.3 & `-38.9%` vs V6.2)**, **pure ambient `19.66 °C` melt-pool air**, **dead-calm bare heater-block sides (`0.30–0.52 m/s`, `-94%` corner pressure vs V6.2)**, **exact `X = 0` bilateral symmetry (`-1.46 / +1.48 m/s`)**, and **room-temp PETG duct tips (`17.4–20.6 °C`)**!

| V6.5 `X = 0` Wireframe Cross-Section (`0–12 m/s`) | V6.5 `0.25 mm` Thermal CHT (`240 °C` Al Block + Brass Nozzle) |
|---|---|
| ![V6.5 X=0 Wireframe Velocity](images/simulations/v6_5/v65_cfd_section_x0_wire.png) | ![V6.5 Thermal CHT X=0](images/simulations/v6_5/v65_cfd_temp_x0.png) |

| V6.5 `Z = 8 mm` Internal Arm & Bullnose Section (Zero Leak!) | V6.5 `Z = 1.2 mm` Nozzle Halo (Exact `X = 0` Symmetry!) |
|---|---|
| ![V6.5 Z=8 Internal Section](images/simulations/v6_5/v65_cfd_section_z8_wire.png) | ![V6.5 Bottom-Up Halo](images/simulations/v6_5/v65_cfd_bottom_z1.png) |

---

## What Changed: V3.2 → V6.5 Evolution

Real-printer gantry checks after V3.2 uncovered physical keep-outs that required a ground-up architectural rethink:

1. **V4 *(Suppressed CAD)*:** Tested raising the vertical 4020 `+12 mm` to soften the 90° bend; invalidated by newly measured carriage top-ceiling (`KO-10`) and endstop switch corridor (`KO-11`).
2. **V5 *(Pre-CFD Export, [`exports/v5/`](exports/v5/))*:** Rotated the 4020 `90°` sideways (`-X` straight-in outlet) to eliminate the 90° plenum slam and pass `KO-11`, **but** failed the newly measured **`KO-10c` far-side ceiling** (`Z ≤ 36.5 mm` beyond `X = 43.4 mm`, `8.5 mm` below carriage top).
3. **V6-A & V6-B *(Drafts, [`exports/v6_a/`](exports/v6_a/), [`exports/v6_b/`](exports/v6_b/))*:** Modeled **`Ghost_PneumaticFitting` (`KO-12`)** rising `13 mm` above the carriage top (precluding a blower directly on top of the carriage) and designed two `Z ≤ 36.5 mm` outside-mounted candidates (`-12°` nose-down V6-A vs. `0°` horizontal V6-B). User selected V6-A, but DfAM audit flagged `356–2,226 mm²` of support-needing overhangs.
4. **V6.1 *(Pre-CFD Export, [`exports/v6_1/`](exports/v6_1/))*:** Split the mount into a **2-piece flat-printing bolted assembly** and locked the duct onto a dead-flat `Z = 2.95 mm` base with a `45°` gabled internal roof (`0.00 mm²` external overhangs). However, geometric audit caught `12.6°–20.1°` height drops and a `14.9°` outward lateral flare violating `REQ-AERO-06`.
5. **V6.2 *(Verified Release, [`exports/v6_2/`](exports/v6_2/))*:** Tilted the 4020 to **`-9.5°` nose-down** (`O = [60.0, 0, 5.0]`), extending the internal run to `62.3+ mm` so **every single duct segment (`S0 → S7`) obeys `9.73°–10.45° ≤ 11.0°`** with **`0°` outward flare**, **`0.00 mm²` external overhangs**, and **`2.13 mm` ceiling margin** under `KO-10c` (`Z_max = 34.37 ≤ 36.50 mm`).
6. **V6.3 *(CFD/CHT Verified, [`exports/v6_3/`](exports/v6_3/))*:** Thinned exits `-46%` to `41.9 mm²`, built `7.0 mm` curved `0° → 12.5° → 25.9°` throats aligned purely along `±Y` at `X = 0`, and added a Hybrid Offset + Curved Airfoil Scoop Splitter under the **65/35 asymmetric scroll blower (`REQ-SIM-05`)**. Eliminated `-X` skew and boosted melt-pool pressure `+127%` (`+14.98 Pa`), **but** the new `Z = 8 mm` wireframe section caught a `~0.35–0.45 mm` Front inner-wall pinch (`~95k mm³/s` leak).
7. **V6.4 *(Pre-CFD Archive, [`exports/v6_4/`](exports/v6_4/))*:** Sealed the V-crotch to `1.50 mm` uniform walls (`0` pinch), shifted the scoop nose `-1.45 mm`, added 8-pt rounded slots & flush `15.70 mm` collar. Superseded before CFD by V6.5's printable bullnose crotch.
8. **V6.5 *(Active Verified Release, [`exports/v6_5/`](exports/v6_5/))*:** Replaced the sharp splitter tip with a **4-perimeter printable `R = 0.85 mm` (`Ø1.70 mm`) bullnose crotch**, set symmetric `4.20 mm` `KO-02` clearance, tightened U-turns to `R = 6.8 mm` (`W = 7.6 mm`), and thinned exits to `H_perp = 2.55 mm` (`34.3 mm²`). **Two-stage GPU CFD & `0.25 mm` `240 °C` CHT verified:** **ZERO V-crotch wall leak**, **lowest bare hotend loss (`14.29 W`)**, **ambient `19.66 °C` melt-pool air**, and **exact `X = 0` bilateral symmetry**!

---

## Key Benefits (V6.5 Verified)

- **ZERO V-Crotch Wall Leak (`RSK-07` CLOSED):** Matched 11-section `1.50 mm` uniform walls + `R = 0.85 mm` (`Ø1.70 mm`, 4 solid perimeters) bullnose crotch completely eliminate V6.3's `~95k mm³/s` wall-pinch leak — proven visually in `v65_cfd_section_z8_wire.png` and quantitatively via mid-arm (`154.8k mm³/s`) to exit (`157.6k mm³/s`) conservation.
- **Best Hotend Thermal Isolation Ever Measured (`14.29 W` Bare Load):** Stage 2 `0.25 mm` genuine-air CHT (`CuZn37-R350` Brass nozzle + `240 °C` `Al 6061-T6` heater block) confirms **`12.65 W`** block loss + **`1.64 W`** brass nozzle loss = **`14.29 W` (`35.7%` of a `40 W` heater → `25.7 W` headroom even without a silicone sock!)** — `-19.7%` lower than V6.3 (`17.79 W`) and `-38.9%` lower than V6.2 (`23.40 W`).
- **Pure Ambient `19.66 °C` Melt-Pool Air & Dead-Calm Heater Block:** Steep `36.8° / 36.7°` downward exit jets dive cleanly below the heater block (`0.30–0.52 m/s` block side calm, `+1.38 / +1.23 Pa` corner pressure = `-94%` vs V6.2), delivering **`19.66 °C`** air directly to `(0, 0, -1.5 mm)` while printed PETG tips stay at room temperature (**`17.4–20.6 °C`**).
- **Exact `X = 0` Bilateral Symmetry (Zero `-X` Skew):** Pure `±Y`-aligned `7.0 mm` straight throats yield `vx = -0.12 / -0.07 m/s` at exits and mirror-symmetric bilateral splash (`vx = -1.46 / +1.48 m/s`, `P = +4.68 / +4.62 Pa` at `X = ±2 mm`).
- **100% Zero-Support Printability & Real Gantry Fit (`KO-10a/b/c`, `KO-12`, `REQ-DFAM-01`):** Clears the `8.5 mm` stepped ceiling drop past `X = 43.4 mm` with `2.13 mm` margin (`Z_max = 34.37 ≤ 36.50 mm`), leaves the Bowden pneumatic fitting 100% open, obeys `≤ 10.70° ≤ 11.0°` across all 18 segments, and prints all 3 parts **flat on the bed with Supports: OFF**.

---

## Honest Drawbacks, Known Trade-offs & Future V6.6 Option

1. **Ultra-Thin `34.3 mm²` Exit Area Trades Raw Flow (`0.334 CFM`) for Thermal Isolation:** Thinning `H_perp` to `2.55 mm` (`-18%` exit area vs. V6.3's `41.9 mm²`) pushed plenum static pressure up to `~109–113 Pa` (near the `135 Pa` outer-scroll stall and above the `78 Pa` inner-tongue stall), dropping total delivered flow from V6.3's `250k` to **`157.6k mm³/s` (`0.334 CFM`)** and `0.75 mm` melt-pool stagnation from `+14.98 Pa` to `+4.14 Pa` (`+10.44 Pa` at `0.25 mm`). While this delivers `19.66 °C` melt-pool air and `14.29 W` thermal efficiency, if maximum bridging airflow (`0.50+ CFM` / `~15 Pa`) is later needed for steep PLA overhangs, a future **V6.6** can simply open `H_perp` back to `3.0–3.2 mm` (`~42–46 mm²`) while retaining V6.5's sealed walls and `R = 0.85 mm` bullnose!
2. **Asymmetric Exit Split (`55.25% / 44.75%`, Slightly Outside `±3%` Target):** Because plenum static pressure (`~109–113 Pa`) exceeded `Fan_InnerTongue_Slow`'s `78 Pa` stall under the severe 65/35 scroll model, `-12.5k mm³/s` recirculated across the slow tongue half, leaving the sealed split at **`55.25% / 44.75%`** (still a massive compression from `> 100% / 0%` upstream bias, and exit jet speeds at `(0, ±13.5, 4.8)` are nearly identical: `8.17 vs. 8.47 m/s`).
3. **Outside Blower `Y` Width (`Y ∈ [-16.75, +24.75 mm]`) Below `Z = 34.4 mm`:** `Mount_CarriageBracket_V6_2` stays strictly inside `KO-11` (`Y ∈ [-10.6, +18.6]`), while the `40 × 40 mm` blower and `Mount_BlowerDeck_V6_2` extend `+5 mm`/side past the carriage `Y` walls at `X = 56..100 mm`. Verify physical `X`/`Y` endstop-switch clearance during dry fit.
4. **Slightly Higher Print Mass (`34.13 g` Total PETG) & Structural FEM Pending:** Thickening V6.5's sealed walls and bullnose brings `Cooling_Duct_V6_5` to `16.67 g` (`+3.11 g` over V6.2; `34.13 g` total with 2-piece mount). Structural/modal `tet10` FEM is not yet run on V6.5 (V3.2 passed `6.2g` FEM at SF `450×` and `495.1 Hz`).

---

## Seven-Way Engineering Evolution & Verification Matrix

> **Methodology Note:** Legacy V2.0–V3.2 ran isothermally at `3.67 CFM` (and failed `KO-10c`). **V6.2** used a symmetric `≤ 2.80 CFM` curve + `240 °C` CHT. **V6.3** & **V6.5** used the stricter **65/35 asymmetric scroll blower (`REQ-SIM-05`)**, nozzle-perspective ray exits (`REQ-AERO-08`), and calibrated `REQ-SIM-06` cross-sections.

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

---

## V6.5 Two-Stage CFD & `0.25 mm` Thermal CHT Gallery

To satisfy FieldCraft's D3Q7 thermal LBM grid-Péclet invariant (`τ_T ≥ 0.505` with genuine 20 °C `Air`) without fudging transport properties, V6.5 ran in **two coupled zero-compromise GPU stages** on an NVIDIA GTX 1050 Ti:
- **Stage 1 (`simulations/Cooling_Duct_V6_5_CFD.fieldcraft`, `836,352` cells, `0.75 mm`):** Full duct + 65/35 asymmetric `≤ 2.80 CFM` 4020 P–Q blower (`t = 0.044 s`, `0.0182%` mass error, `max_mach = 0.0940`, zero V-crotch wall leak).
- **Stage 2 (`simulations/Cooling_Duct_V6_5_CHT_Local.fieldcraft`, `2,257,920` cells, `0.25 mm`):** Zoomed hotend + duct exits matched **102.0%** to Stage 1 flow (`160.8k mm³/s`), genuine 20 °C `Air` (`τ_T = 0.50510`), **`Al 6061-T6`** `240 °C` heater block (`12.65 W` loss, `Bi = 0.0022`), and **`CuZn37-R350`** brass nozzle (`1.64 W` loss, `240.0 → 238.12 °C`).

| V6.5 Shaded `X = 0` Velocity Slice (`0–12 m/s`) | V6.5 3D Airflow Streamlines (`96` Seeds, Asymmetric Inlet) |
|---|---|
| ![V6.5 Shaded X=0 Slice](images/simulations/v6_5/v65_cfd_side_x0.png) | ![V6.5 3D Streamlines](images/simulations/v6_5/v65_cfd_streamlines.png) |
| *Symmetric `36.8°/36.7°` jets diving cleanly below the bare heater block directly into the melt pool.* | *Smooth twin-arm flow around the `R = 6.8 mm` U-turns with zero V-crotch leakage and strict under-block clearance.* |

---

## Repository Structure

```text
CBotN1/
├── LICENSE                                          # MIT Open-Source License
├── README.md                                        # V6.5 overview, tradeoffs, 7-way matrix & build guide
├── Toolhead redesign.sc                             # Master parametric SolidCraft CAD (V1–V6.4 suppressed; V6.5 active)
├── docs/                                            # SEPM Engineering Documentation Suite
│   ├── 01_SRS_Requirements.md                       # Requirements (KO-01..KO-12, REQ-AERO-04..08, REQ-DFAM-01, REQ-SIM-03..06)
│   ├── 02_SDD_System_Design.md                      # System Design Document (V3.2 baseline & V6 zero-support ≤ 11° redesign)
│   ├── 03_VVP_Verification_and_Validation.md        # Full VVP report: V6.5 Stage 1/2 CFD & CHT probes + 7-way matrix
│   ├── 04_PMP_Project_Log_and_Build_Guide.md        # V1→V6.5 revision log, risk register, V6.5 BOM & print settings
│   └── archive/                                     # Original V1/V2 draft specs & legacy OpenSCAD model
├── exports/                                         # Versioned STL/3MF & neutral STEP CAD exports (see exports/README.md)
│   ├── README.md                                    # Master export index & pre-CFD slicer printability gate
│   ├── v6_5/                                        # ACTIVE V6.5: Zero-Leak Bullnose + Thin Ray-Exits + 2.8 CFM & 240 °C CHT Verified
│   │   ├── CBotN1_All_Printable_Parts_V6_5.3mf      # Combined plate — ALL 3 parts laid flat on bed (0 supports!)
│   │   ├── Cooling_Duct_V6_5.stl / .step            # V6.5 duct (16.67 g PETG, sealed 1.50 mm walls, R0.85 bullnose)
│   │   ├── Mount_CarriageBracket_V6_2.stl / .step   # Carriage bracket (6.36 g PETG, flat on -Y)
│   │   ├── Mount_BlowerDeck_V6_2.stl / .step        # Blower deck (11.10 g PETG, flat w = 19.3, flush M3 nut pockets)
│   │   ├── CBotN1_Printable_Assembly_V6_5.step      # Complete V6.5 printable assembly STEP
│   │   └── Cooling_Duct_V6_5_CFD_Scene.step         # V6.5 full scene STEP used in FieldCraft CFD/CHT
│   ├── v6_4/, v6_3/, v6_2/, v6_1/                   # Prior V6 iterations (archived)
│   ├── v6_a/ & v6_b/                                # V6-A (-12°) & V6-B (0°) initial KO-10c candidates
│   ├── v5/                                          # V5 sideways 4020 (superseded by KO-10c)
│   ├── v3_2/                                        # Legacy V3.2 CFD & FEM verified baseline (vertical 4020)
│   ├── v3_1/, v2/, v1/                              # Archived earlier duct iterations
│   └── shared/                                      # Cross-version Fit_Check_Coupon.stl / .step
├── simulations/                                     # FieldCraft CFD/CHT/FEM files (ignored by Git >100 MB)
│   ├── README.md                                    # Simulation inventory & REQ-SIM-03..06 reproduction standards
│   ├── Cooling_Duct_V6_5_CFD.fieldcraft             # Active V6.5 Stage 1 Asymmetric CFD (local)
│   ├── Cooling_Duct_V6_5_CHT_Local.fieldcraft       # Active V6.5 Stage 2 0.25 mm 240 °C CHT (local)
│   ├── v6_3/, v6_2/                                 # Prior V6.2 & V6.3 CFD/CHT runs (local)
│   ├── v3_2/                                        # Legacy V3.2 CFD & 6.2g tet10 FEM (local)
│   └── v3_1/, v2/                                   # Archived earlier simulation runs (local)
└── images/
    ├── simulations/                                 # Versioned V2–V6.5 CAD, CFD, Thermal CHT & FEM renders (v2/..v6_5/)
    └── reference/                                   # Calibration photos (Fan_V1/V2, printer_measurements, crops), envelopes & aero_rules
```

---

## Quick-Start: Printing & Assembly (V6.5 — Zero Supports)

1. **Slice & Print [`exports/v6_5/CBotN1_All_Printable_Parts_V6_5.3mf`](exports/v6_5/CBotN1_All_Printable_Parts_V6_5.3mf)** *(or individual STLs in `exports/v6_5/`)*:
   - **Material:** Glossy PETG (minimum — V6.5 CHT proves tips stay `17.4–20.6 °C`), ABS, or ASA.
   - **Orientation:** All 3 parts are **pre-laid flat on their tagged `body.print_face`** — set **Supports: OFF** (`0.00 mm²` external overhangs; internal `45°` gable roof bridges only `4.50 mm`).
   - **Settings:** `0.40 mm` nozzle, **`0.16 mm` layer height**, **4 perimeters** (prints solid `1.50 mm` walls & `Ø1.70 mm` bullnose crotch with zero pinholes!), `20–25%` gyroid infill, `30–50%` bridge cooling for PETG.
2. **Hardware BOM:**
   - `1×` 4020 24 V Radial Blower (`28 × 19 mm` outlet, 3 mounting ears)
   - `1×` Silicone Heater-Block Sock *(optional/recommended — V6.5 already holds bare hotend loss to `14.29 W = 35.7%` of 40 W)*
   - `2×` M3×10 mm SHCS (`Mount_CarriageBracket_V6_2` → carriage top)
   - `2×` M3×10 mm SHCS + `2×` M3 hex nuts (`Mount_CarriageBracket_V6_2` ↔ `Mount_BlowerDeck_V6_2` lap joint)
   - `3×` M3×25 mm SHCS + `3×` M3 hex nuts (4020 blower ears into `3×` flush top hex nut pockets on `Mount_BlowerDeck_V6_2`; lower ear also locks `Cooling_Duct_V6_5` 3rd-ear tab)
3. **Dry-Fit Check:** Seat the 4020 outlet snugly into the tightened `+0.15 mm`/side collar, lock the 3rd-ear bolt, and verify `~2.95 mm` nozzle-to-bed clearance and `X`/`Y` endstop clearance before homing.

---

## Documentation Index (SEPM)

- **[01 — System Requirements Specification (SRS)](docs/01_SRS_Requirements.md):** Full keep-outs (`KO-01..KO-12`), aerodynamic rules (`REQ-AERO-01..08`), zero-support DfAM (`REQ-DFAM-01`), `≤ 2.80 CFM` fan cap (`REQ-SIM-03`), Brass/Aluminum CHT (`REQ-SIM-04`), asymmetric blower (`REQ-SIM-05`), and calibrated renders (`REQ-SIM-06`).
- **[02 — System Design Document (SDD)](docs/02_SDD_System_Design.md):** V3.2 baseline & V6 `-9.5°` zero-support 3-part geometry, `≤ 11°` math, and SolidCraft feature tree.
- **[03 — Verification & Validation Report (VVP)](docs/03_VVP_Verification_and_Validation.md):** Complete V6.5 two-stage CFD + `0.25 mm` CHT probe tables, thermal power budget, traceability matrix, and 7-way benchmark.
- **[04 — Project Management Plan & Build Guide (PMP)](docs/04_PMP_Project_Log_and_Build_Guide.md):** V1→V6.5 revision log, risk register (`RSK-07` closed), V6.5 BOM, and zero-support slicing/assembly guide.

---

## License

This project — including all parametric CAD models, print exports (`.stl`, `.3mf`, `.step`), simulation documentation, and renders — is **open source** and released under the **[MIT License](LICENSE)**. You are free to use, print, modify, and redistribute it with attribution.
