# NH3 charge-biased OPES Explore

From `3_ammonia_dehydrogenation_FeCo/`, after model export and runtime setup:

```bash
LMP=/path/to/modified/lmp bash enhanced_sampling/run.sh
```

The launcher uses one GPU with Kokkos. The starting geometry contains a
five-layer slab of 120 metal atoms and one NH3 molecule. Atom types map to
Co, Fe, N, H; N is ID 121 and H atoms are 122–124. Explicit groups retain the
source's mobile metal atoms and fixed bottom two layers. PLUMED monitors
N–H and metal coordination, and biases the exported hydrogen charge-count CV
through `EXTRACV NAME=CHARGECV`; `TOTALCHARGE` is also monitored.

`plumed.dat` is copied unchanged from the supplied `NH3/q_explore` input.
It uses OPES_METAD_EXPLORE at 700 K, PACE=200, BARRIER=1.2 eV. Upper walls
restrain the smooth maximum N–H distance (2.2 angstrom); a lower wall
restrains nitrogen coordination (0.6) to the mobile metal group. Units are
angstrom and eV.

The LAMMPS input retains the source settings, except for portable paths,
removing the cluster wall-time limit, and reducing the run to 2,000 steps
(1 ps at 0.5 fs). The CSVR target is 700 K with damping 0.01 ps; mobile atoms
start at 300 K. The reflecting wall acts on nitrogen at z=11 angstrom.
The H mass is **2.016 amu**, as in the source input. These choices are
preserved explicitly rather than silently replacing them with other values.

The manuscript describes a barrier of 1.25 eV and thermostat damping of
0.1 ps, differing from these supplied inputs. This folder follows the input
files and is an instructional example, not exact reproduction of the reported
8 ns trajectory. The charge-sign convention is discussed in `../models/README.md`.

Inspect `COLVAR`, `KERNELS`, `log.plumed`, `log.lammps`, and `traj.lammps`.
Use a fresh directory for each run; trajectory and log outputs may append.
The short example checks execution, not physical convergence. Change the
`run` step count for longer sampling. No training data or model is bundled.
