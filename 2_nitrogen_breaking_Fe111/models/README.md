# Compile for LAMMPS

```bash
python models/create_lammps_model.py /path/to/your/model.model
```

Run in the multitask MACE environment. Output defaults to
`models/model-lammps_charge.pt`; override with `--output`. 
The wrapper must import `charge_cv_expr.py` as in the reference workflow;
this script's directory is on Python's import path when invoked as above.
Export converts the model to CPU float64 and compiles it with e3nn/TorchScript.

The expression `c[-2:].sum() - 10` assumes the final two predictions belong
to the nitrogen atoms and represent electron populations with neutral
reference 5 per N. Positive CV values indicate excess electron population
on N2 under this convention. The supplied geometry contains 192 Fe atoms,
then N atoms with IDs 193 and 194. Preserve this ordering; for other systems
adapt the expression, charge convention, and PLUMED atom groups together.
