# Nitrogen dissociation on Fe(111)

Train a compatible model using [the training workflow](../1_training_mace_charge/README.md),
or supply your own model. From this directory, export and run:

```bash
python models/create_lammps_model.py ../1_training_mace_charge/stage2/model-00.model
LMP=/path/to/lmp bash enhanced_sampling/run.sh
```

See the subdirectory READMEs for assumptions. The charge CV sums the two
nitrogen electron populations relative to 10 electrons. The PLUMED file also
contains commented distance and distance-plus-coordination baseline biases.
Enable only one OPES Explore block at a time. Models are user supplied.
