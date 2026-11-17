# Two-stage multitask training

## Training data

To train your model you should provide `train.xyz` and `valid.xyz` in extended XYZ format. Each frame must
contain species, positions (angstrom), cell, periodicity, total `energy` (eV),
per-atom `forces` (eV/angstrom), and per-atom scalar `charge` labels.

Use consistent energy references and charge conventions across both splits, e.g. by subtracting the electron populations with neutral references to obtain net atomic charges. 

## training

Run from this directory:

```bash
bash train_stage1.sh
bash train_stage2.sh
```

The scripts run sequentially. One model (seed 24)
is trained on a single device.  
The following are the parameters used in the paper:

| Setting | Stage 1 | Stage 2 |
|---|---:|---:|
| Energy weight | 1 | 1000 |
| Force weight | 100 | 100 |
| Charge weight | 1 | 50 |
| Requested learning rate | 0.01 | 0.001 |
| Maximum epoch | 800 | 1400 |

Stage 2 copies stage 1 checkpoints and resumes with `--restart_latest`,
using the same model name and seed. The epoch limit is cumulative. 
Both stages use a 6 angstrom cutoff, two interactions, 256 channels, `max_L=0`,
and batch size 20. Outputs go to `stage1/` and `stage2/`; export
`stage2/model-00.model`. 

