# FieldCraft Simulations (CFD & FEM)

The full binary FieldCraft result archives (`~380–750 MB` each) exceed GitHub's 100 MB single-file push limit and are excluded via `.gitignore`.

## Local Files (Ignored by Git)
- **`Cooling_Duct_V3_2_CFD.fieldcraft`** (`~750 MB`) — Active V3.2 3D GPU Lattice-Boltzmann CFD (`501,760` cells, `0.75 mm` spacing, GDSTime 4020 24 V P–Q curve, Air `20 °C`) built from `../exports/Cooling_Duct_V3_2_CFD_Scene.step`.
- **`Cooling_Duct_V3_2_FEM.fieldcraft`** (`~739 MB`) — Active V3.2 6.2g Dynamic Static & 5-Mode Modal FEM (`44,425` quadratic `tet10` elements, `81,543` nodes, PETG `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`) built from `../exports/Cooling_Duct_V3_2.step`.
- `Cooling_Duct_V3_CFD.fieldcraft` (`~529 MB`) & `Cooling_Duct_V3_FEM.fieldcraft` (`~604 MB`) — Archived V3.1 high-Q roof-ramp benchmark.
- `Cooling_Duct_V2_CFD.fieldcraft` (`~383 MB`) & `Cooling_Duct_V2_FEM.fieldcraft` (`~393 MB`) — Archived V2.0/V2.1 benchmark.

## Reproducing or Distributing
- All verified simulation parameters, boundary conditions, probe tables, and 4-way comparisons (V2.0 vs. V2.1 vs. V3.1 vs. V3.2) are documented in [`../docs/03_VVP_Verification_and_Validation.md`](../docs/03_VVP_Verification_and_Validation.md) and rendered in [`../images/simulations/`](../images/simulations/).
- To publish the `.fieldcraft` binaries on GitHub, attach them as **GitHub Release assets** (up to 2 GB/file).
