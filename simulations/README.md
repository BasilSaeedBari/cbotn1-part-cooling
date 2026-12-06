# FieldCraft Simulations (CFD & FEM)

The full binary FieldCraft result archives (`Cooling_Duct_V2_CFD.fieldcraft` ~365 MB and `Cooling_Duct_V2_FEM.fieldcraft` ~374 MB) exceed GitHub's 100 MB single-file push limit and are excluded via `.gitignore`.

## Local Files (Ignored by Git)
- `Cooling_Duct_V2_CFD.fieldcraft` — 3D GPU Lattice-Boltzmann CFD (`408,576` cells, GDSTime 4020 24 V P–Q curve, Air 25 °C) built from `../exports/Cooling_Duct_V2_CFD_Scene.step`.
- `Cooling_Duct_V2_FEM.fieldcraft` — 6.2g Dynamic Static & 5-Mode Modal FEM (`55,671` tet4 elements, PETG `E = 2,100 MPa`, `ν = 0.38`, `ρ = 1.27 g/cm³`) built from `../exports/Cooling_Duct_V2.step`.

## Reproducing or Distributing
- All verified simulation parameters, boundary conditions, probe tables, and rendered outputs are documented in [`../docs/03_VVP_Verification_and_Validation.md`](../docs/03_VVP_Verification_and_Validation.md) and [`../images/simulations/`](../images/simulations/).
- To publish the `.fieldcraft` binaries on GitHub, attach them as **GitHub Release assets** (up to 2 GB/file).
