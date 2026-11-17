# Charge-based collective variables for enhanced sampling

Minimal code companion for *Charge-Based Collective Variables for Enhanced
Sampling of Catalytic Reactions*. The repository has three workflow folders:

- [1_training_mace_charge](1_training_mace_charge/README.md): two-stage
  energy/force/charge multitask training.
- [2_nitrogen_breaking_Fe111](2_nitrogen_breaking_Fe111/README.md): nitrogen
  model export, charge-biased OPES, and geometric baselines.
- [3_ammonia_dehydrogenation_FeCo](3_ammonia_dehydrogenation_FeCo/README.md):
  model export with the hydrogen charge-count CV and OPES.

## Setup

This uses the [multitask MACE implementation](https://github.com/luigibonati/mace)
and [modified LAMMPS code](https://github.com/luigibonati/lammps).
Follow their installation instructions. Select compatible versions providing
`EnergyChargesMACE`, `LAMMPS_MACE_CHARGE`, the charge-aware `mace` pair style,
and the PLUMED `CHARGECV`/`TOTALCHARGE` interface.

