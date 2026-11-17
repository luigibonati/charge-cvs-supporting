# Ammonia dehydrogenation on FeCo(110)

Minimal charge-biased OPES Explore example. Supply a compatible
multitask model, then run from this directory:

```bash
python models/create_lammps_model.py /path/to/your/model.model
LMP=/path/to/lmp bash enhanced_sampling/run.sh
```

See the shared setup in `../README.md`, the CV details in `models/README.md`,
and the simulation assumptions in `enhanced_sampling/README.md`.
Check the scripts in `../1_training_mace_charge/` for the model training recipe.
