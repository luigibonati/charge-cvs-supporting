# OPES Explore on charge transfer

From `2_nitrogen_breaking_Fe111/`, after exporting a compatible model:

```bash
LMP=/path/to/modified/lmp bash enhanced_sampling/run.sh
```

Activate your LAMMPS/LibTorch/PLUMED runtime environment first. The launcher
uses one GPU, Kokkos and `mace no_domain_decomposition`. Adapt launcher flags
for a CPU build according to its instructions.

The geometry contains 192 Fe atoms and two N atoms. The first 32 Fe atoms are
fixed; the others evolve at 700 K with a CSVR thermostat and 0.5 fs timestep.
The x/y directions are periodic and an upper reflecting wall confines z.
Minimization precedes dynamics. The default 2,000 steps correspond to 1 ps;
change `nsteps` in `in.lammps` for longer sampling.

PLUMED biases `CHARGECV` (named `qN2`) with OPES_METAD_EXPLORE at 700 K,
pace 200 steps and barrier 1 eV. It also monitors `TOTALCHARGE`, N-N distance,
surface separation and coordination. An N-N upper wall at 2 angstrom uses
the reference wall parameters. PLUMED uses angstrom and eV, consistent with
LAMMPS metal units.

`plumed.dat` also includes commented reference baseline blocks for biasing
the N-N distance alone (`ARG=d_n2`) or jointly with N-Fe coordination
(`ARG=d_n2,coord`). To select a baseline, comment out the complete charge-bias
block and uncomment the complete chosen block. Keep exactly one bias block
active. All three protocols use the same OPES Explore pace, barrier and
temperature. The charge-aware model and charge monitors remain in use for
the baselines; only the biased variables change. Run each protocol in a
separate fresh directory.

Outputs include `COLVAR`, `KERNELS`, `log.plumed`, `log.lammps` and
`traj.lammps`. A short run checks execution only, not sampling convergence.
Use a fresh copy of this directory for each run to avoid mixing appended
outputs. Restart files are written, but each invocation starts from the
supplied geometry.
