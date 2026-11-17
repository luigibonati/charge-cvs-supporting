# Hydrogen charge-count CV and export

From `3_ammonia_dehydrogenation_FeCo/`, run in the multitask MACE environment:

```bash
python models/create_lammps_model.py /path/to/your/feco-model.model
```

This exports a user-supplied model to `models/model-lammps_charge.pt`
(`--output` overrides the destination). The wrapper imports the accompanying
`charge_cv_expr.py`. Export converts to CPU float64 and compiles with
TorchScript/e3nn, just as in the nitrogen example. 

The expression for the scalar charge CV is:

```python
torch.sum(0.5 * (1 - torch.tanh(c[-3:] / 0.3)))
```

It smoothly counts the three hydrogens with **negative predicted values**:
a strongly negative value contributes approximately 1, zero contributes 0.5,
and a strongly positive value contributes approximately 0.

Note: the CV depends on the configuration. The last three atoms must remain H (IDs 122–124), 
following N (121) and 120 metal atoms. These same three H atoms contribute throughout 
dehydrogenation, regardless of their instantaneous bonding. If the geometry or ordering change, 
a new model should be compiled. 
