# CBotN1 Part-Cooling Exports Index

Every design revision is stored in its own versioned folder containing print-ready meshes (`.stl`, `.3mf`) and neutral CAD solids (`.step`).

> **SEPM Pre-CFD Printability Gate:** Starting with **V5**, all printable `.stl`, `.3mf`, and `.step` files are exported into `exports/<version>/` **before** running CFD or FEM so printability, bed contact, wall thickness, and support requirements can be checked in a slicer first.

---

## Version Directory Map

| Folder | Revision | Orientation / Architecture | CFD / FEM Status | Key Files |
|---|---|---|---|---|
| **[`v6_5/`](v6_5/)** *(Active Release — CFD & CHT Verified!)* | **V6.5** | **`-9.5°` Zero-Support + Blunt `R = 0.85 mm` (`1.70 mm` 4-perimeter) Bullnose Crotch + Sealed `1.50 mm` Walls + Steady Taper into `R = 6.8 mm` (`W = 7.6 mm`) U-Turn + `H_perp = 2.55 mm` (`34.3 mm²`) `26.5°` Rounded Exits (`4.20 mm` `KO-02`, `≤ 10.7°` all 18 segs)** | **Asymmetric `2.80 CFM` CFD & `0.25 mm` `240 °C` CHT Verified** (`valid: true`, `0` interferences, **ZERO V-crotch wall leak**, `157.6k mm³/s`, `55.25/44.75%`, `11.63 m/s` peak, **`14.29 W` bare hotend load `-39%` vs V6.2**, **`19.66 °C`** melt-pool air, tips **`17.4–20.6 °C`**) | `Cooling_Duct_V6_5.stl/.step`, `Mount_CarriageBracket_V6_2.stl/.step`, `Mount_BlowerDeck_V6_2.stl/.step`, `CBotN1_All_Printable_Parts_V6_5.3mf`, `CBotN1_Printable_Assembly_V6_5.step`, `Cooling_Duct_V6_5_CFD_Scene.step` |
| **[`v6_4/`](v6_4/)** *(Pre-CFD Archive — Superseded by V6.5 Bullnose & Thin Exit)* | **V6.4** | `-9.5°` Zero-Support + `1.50 mm` Sealed V-Crotch Walls + `-1.45 mm` Sharp Curved Scoop + `R = 7.0 mm` U-Turn | Superseded before CFD (`valid: true`, `0` interferences) | `Cooling_Duct_V6_4.stl/.step`, `CBotN1_All_Printable_Parts_V6_4.3mf`, `Cooling_Duct_V6_4_CFD_Scene.step` |
| **[`v6_3/`](v6_3/)** *(CFD/CHT Verified — Superseded by V6.4 Wall Fix)* | **V6.3** | `-9.5°` Zero-Support + `41.9 mm²` Thin Nozzle-Perspective Ray Exits (`0°→12.5°→25.9°`, `X = 0` zero skew) + Hybrid Offset/Curved Scoop Splitter (`38%/62%` bore) | **Asymmetric `2.80 CFM` CFD & `240 °C` CHT Verified** (`+127%` melt-pool P `14.98 Pa`, `-24%` bare loss `17.8 W`, `26.6 °C` melt pool; *superseded by V6.4 Front wall-pinch fix*) | `Cooling_Duct_V6_3.stl/.step`, `Mount_CarriageBracket_V6_2.stl/.step`, `Mount_BlowerDeck_V6_2.stl/.step`, `CBotN1_All_Printable_Parts_V6_3.3mf`, `CBotN1_Printable_Assembly_V6_3.step`, `Cooling_Duct_V6_3_CFD_Scene.step` |
| **[`v6_2/`](v6_2/)** *(CFD & CHT Verified)* | **V6.2** | `-9.5°` Nose-Down Zero-Support + Strictly `≤ 11°` Convergence Edition (`78 mm²` exits, centered split) | **CFD & `240 °C` Brass/Al CHT Verified** (`≤ 2.80 CFM`, `49.92/50.08%`, `12.38 m/s`, `23.4 W` bare, tips `20–25 °C`; FEM pending) | `Cooling_Duct_V6_2.stl/.step`, `Mount_CarriageBracket_V6_2.stl/.step`, `Mount_BlowerDeck_V6_2.stl/.step`, `CBotN1_All_Printable_Parts_V6_2.3mf`, `CBotN1_Printable_Assembly_V6_2.step`, `Cooling_Duct_V6_2_CFD_Scene.step` |
| **[`v6_1/`](v6_1/)** *(Superseded by `≤ 11°` Rule)* | **V6.1** | `-12°` Nose-Down V6-A Zero-Support DfAM (*superseded by V6.2 `≤ 11°` per-segment convergence*) | Superseded before CFD | `Cooling_Duct_V6_1.stl/.step`, `Mount_CarriageBracket_V6_1.stl/.step`, `Mount_BlowerDeck_V6_1.stl/.step`, `CBotN1_All_Printable_Parts_V6_1.3mf` |
| **[`v6_a/`](v6_a/)** *(Draft — Needed Supports)* | **V6-A** | Low-slung `-12°` nose-down tilted 4020 (*superseded by zero-support `v6_1/`*) | Superseded before CFD | `Cooling_Duct_V6A.stl/.step`, `Top_Carriage_Mount_V6A.stl/.step`, `Blower_4020_V6A.stl/.step`, `CBotN1_All_Printable_Parts_V6A.3mf` |
| **[`v6_b/`](v6_b/)** *(Current Candidate B)* | **V6-B** | `0°` flat-horizontal high-clearance 4020 (`KO-10a/b/c` & `KO-12` compliant, `13 mm` bed clearance, orthogonal mount) | **Pre-CFD Visual & Slicer Gate** (`valid: true`, `0` interferences) | `Cooling_Duct_V6B.stl/.step`, `Top_Carriage_Mount_V6B.stl/.step`, `Blower_4020_V6B.stl/.step`, `CBotN1_All_Printable_Parts_V6B.3mf`, `Cooling_Duct_V6B_CFD_Scene.step` |
| **[`v5/`](v5/)** *(Superseded by `KO-10c`)* | **V5** | Sideways `90°`-rotated 4020 (`-X` straight-in outlet) — *failed `KO-10c` (`Z > 36.5` past `X = 43.4`)* | Superseded before CFD | `Cooling_Duct_V5.stl/.step`, `Top_Carriage_Mount_V5.stl/.step`, `Blower_4020_V5.stl/.step`, `CBotN1_All_Printable_Parts_V5.3mf` |
| *`v4` (CAD-only)* | **V4** | Raised vertical 4020 (`+12 mm`) — *superseded by `KO-10`/`KO-11` before export* | Not simulated (suppressed in `Toolhead redesign.sc`) | Non-destructively preserved in master CAD |
| **[`v3_2/`](v3_2/)** *(Verified Baseline)* | **V3.2** | Vertical 4020, `7.5 mm` pipes, `9.35° < 11°` taper, `0°→14°→28°` curved bend | **CFD & FEM Verified** (legacy `3.67 CFM` curve) | `Cooling_Duct_V3_2.stl/.step`, `Top_Carriage_Mount.stl/.step`, `Blower_4020_Parametric.stl/.step`, `CBotN1_All_Printable_Parts_V3_2.3mf`, `Cooling_Duct_V3_2_CFD_Scene.step` |
| **[`v3_1/`](v3_1/)** *(Archived)* | **V3.1** | Vertical 4020, `8.6 mm` roof-ramp pipes | CFD & FEM Verified | `Cooling_Duct_V3.stl/.step`, `CBotN1_All_Printable_Parts_V3.3mf` |
| **[`v2/`](v2/)** *(Archived)* | **V2.0 / V2.1** | Vertical 4020, converging elbow (`11.2 mm` box chute) | CFD & FEM Verified | `Cooling_Duct_V2.stl/.step`, `CBotN1_All_Printable_Parts_V2.3mf` |
| **[`v1/`](v1/)** *(Archived)* | **V1** | Vertical 4020, initial flat-plenum baseline | Archived | `Cooling_Duct.stl/.step`, `CBotN1_All_Printable_Parts.3mf` |
| **[`shared/`](shared/)** | **Shared** | Cross-version carriage/collar test gauge | Verified | `Fit_Check_Coupon.stl/.step` |

---

## V5 Slicer Printability Check Notes (`exports/v5/`)

- **`Top_Carriage_Mount_V5.stl`** (`15.46 g` PETG): Already laid flat on its `-Y = -10.6 mm` print face (`2,212 mm²` bed contact) — **100% support-free** (`0` external overhangs; only small `3.5 mm` bolt holes and `5.7 mm` hex nut-pocket ceilings).
- **`Cooling_Duct_V5.stl`** (`9.46 g` PETG): Exported upright (`+Z` up) for inspection in your slicer. Check bed contact between the twin horn bottoms (`Z = 2.99 mm`) and the collar base (`Z = 5.10 mm`) as well as the `+X` collar face (`X = 56.5 mm` vs. `V5_EarLockBoss` at `X = 57.75 mm`) before approving CFD — we can add a flat print foot or chamfer any overhang if needed.
- **`CBotN1_All_Printable_Parts_V5.3mf`**: Combined plate containing `Top_Carriage_Mount_V5` (flat on print face) + `Cooling_Duct_V5`.
