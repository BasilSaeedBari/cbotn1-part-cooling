# FieldCraft Simulations (CFD & FEM)

The full binary FieldCraft result archives (`~380–750 MB` each) exceed GitHub's 100 MB single-file push limit and are excluded via `.gitignore`.

## Mandatory V6.2+ CFD Setup Standards (`REQ-SIM-03` & `REQ-SIM-04`)
- **Blower Cap (`REQ-SIM-03`):** 4020 radial blower P–Q curve capped at **`≤ 2.80 CFM` (`1,321,454 mm³/s`)** free delivery.
- **Hotend Conjugate Heat Transfer (`REQ-SIM-04`):** Coupled thermal-fluid CHT (`thermal` + `thermal.solids`) enabled in FieldCraft using:
  - **`Ghost_Nozzle` — Brass (`CuZn37-R350`, FieldCraft library):** `ρ = 8,440 kg/m³`, `k = 120.0 W/(m·K)`, `c_p = 377 J/(kg·K)`.
  - **`Ghost_HeaterBlock` — Aluminum (`Al 6061-T6`):** `ρ = 2,700 kg/m³`, `k = 167.0 W/(m·K)`, `c_p = 896 J/(kg·K)`.
  - **Fluid (`air`, FieldCraft library):** `T_amb = 20 °C` ambient inlet, temperature-dependent viscosity/conductivity/heat capacity.

## Local Files (Ignored by Git, Organized by Version)
- **`Cooling_Duct_V6_5_CFD.fieldcraft`** — **Active V6.5 Stage 1 Full-Duct Asymmetric-Blower GPU CFD** (`836,352` cells, `0.75 mm`, `65/35` asymmetric `≤ 2.80 CFM` scroll curve, `t = 0.044 s`, `0.0182%` mass error, `max_mach = 0.0940`, **ZERO V-crotch wall leak**, `157.6k mm³/s` delivered, `55.25/44.75%` split, `11.63 m/s` peak, `36.8°/36.7°` downward aim, exact `X = 0` bilateral symmetry) built from `../exports/v6_5/Cooling_Duct_V6_5_CFD_Scene.step`.
- **`Cooling_Duct_V6_5_CHT_Local.fieldcraft`** — **Active V6.5 Stage 2 Local Hotend `0.25 mm` 3D Thermal CHT** (`2,257,920` cells, genuine 20 °C `Air`, `τ_T = 0.50510`, `CuZn37-R350` Brass nozzle + `240 °C` `Al 6061-T6` heater block, matched **`102.0%`** to Stage 1; **`14.29 W`** bare loss `-19.7%` vs V6.3 / `-38.9%` vs V6.2, melt-pool **`19.66 °C`**, duct tips **`17.4–20.6 °C`**).
- **`v6_3/Cooling_Duct_V6_3_CFD.fieldcraft`** (`734.9 MB`) — Previous V6.3 Stage 1 Full-Duct Asymmetric-Blower GPU CFD (`867,328` cells, `0.75 mm`, `65/35` asymmetric `≤ 2.80 CFM` scroll curve, `12.50 m/s` peak, `+14.98 Pa` melt pool, `29.5°/32.1°` downward aim, zero `-X` skew, `54.4/45.6%` split) built from `../exports/v6_3/Cooling_Duct_V6_3_CFD_Scene.step`.
- **`v6_3/Cooling_Duct_V6_3_CHT_Local.fieldcraft`** (`1,268.9 MB`) — Previous V6.3 Stage 2 Local Hotend `0.25 mm` 3D Thermal CHT (`2,386,944` cells, genuine 20 °C `Air`, `τ_T = 0.5051`, `CuZn37-R350` Brass nozzle + `240 °C` `Al 6061-T6` heater block, matched `96.6%` to Stage 1; `17.79 W` bare loss, melt-pool `26.64 °C`, duct tips `20–23 °C`).
- **`v6_2/Cooling_Duct_V6_2_CFD.fieldcraft`** (`534.1 MB`) — Previous V6.2 Stage 1 Full-Duct 3D GPU CFD (`805,376` cells, `0.75 mm` spacing, symmetric `≤ 2.80 CFM` curve).
- **`v6_2/Cooling_Duct_V6_2_CHT_Local.fieldcraft`** (`556.9 MB`) — **Active V6.2 Stage 2 Local Hotend `0.25 mm` 3D Thermal CHT** (`2,306,304` cells, genuine 20 °C `Air`, `τ_T = 0.5051`, `CuZn37-R350` Brass nozzle + `240 °C` `Al 6061-T6` heater block, matched 95.5% to Stage 1 exit flow; `23.40 W` bare loss, duct tips `20–25 °C`, melt-pool air `31.4 °C`).
- **`v3_2/Cooling_Duct_V3_2_CFD.fieldcraft`** (`~750 MB`) — Legacy V3.2 isothermal 3D GPU Lattice-Boltzmann CFD (`501,760` cells, `0.75 mm` spacing, `3.67 CFM` GDSTime 4020 curve, Air `20 °C`) built from `../exports/v3_2/Cooling_Duct_V3_2_CFD_Scene.step`.
- **`v3_2/Cooling_Duct_V3_2_FEM.fieldcraft`** (`~739 MB`) — Legacy V3.2 6.2g Dynamic Static & 5-Mode Modal FEM (`44,425` quadratic `tet10` elements, `81,543` nodes, PETG `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`) built from `../exports/v3_2/Cooling_Duct_V3_2.step`.
- `v3_1/Cooling_Duct_V3_CFD.fieldcraft` (`~529 MB`) & `v3_1/Cooling_Duct_V3_FEM.fieldcraft` (`~604 MB`) — Archived V3.1 high-Q roof-ramp benchmark.
- `v2/Cooling_Duct_V2_CFD.fieldcraft` (`~383 MB`) & `v2/Cooling_Duct_V2_FEM.fieldcraft` (`~393 MB`) — Archived V2.0/V2.1 benchmark.

## Reproducing or Distributing
- All verified simulation parameters, boundary conditions, probe tables, and 4-way comparisons (V2.0 vs. V2.1 vs. V3.1 vs. V3.2) are documented in [`../docs/03_VVP_Verification_and_Validation.md`](../docs/03_VVP_Verification_and_Validation.md) and rendered in [`../images/simulations/`](../images/simulations/).
- To publish the `.fieldcraft` binaries on GitHub, attach them as **GitHub Release assets** (up to 2 GB/file).
