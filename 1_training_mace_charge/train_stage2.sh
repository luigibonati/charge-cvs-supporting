#!/usr/bin/env bash
set -euo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$ROOT"
for split in train valid; do
    [[ -f "$ROOT/data/$split.xyz" ]] || { echo "Missing $ROOT/data/$split.xyz" >&2; exit 1; }
done
shopt -s nullglob
checkpoints=(stage1/checkpoints/model-00_run-24*)
((${#checkpoints[@]})) || { echo "Run stage 1 first: no checkpoints found" >&2; exit 1; }
[[ ! -e stage2 ]] || { echo "stage2 already exists; use a fresh output directory" >&2; exit 1; }
mkdir -p stage2/checkpoints
cp -p "${checkpoints[@]}" stage2/checkpoints/
cd stage2
mace_run_train \
    --name=model-00 --seed=24 --device="${DEVICE:-cuda}" --default_dtype=float32 \
    --model=EnergyChargesMACE --error_table=EnergyChargesRMSE \
    --r_max=6.0 --num_interactions=2 --num_channels=256 --max_L=0 \
    --train_file="$ROOT/data/train.xyz" --valid_file="$ROOT/data/valid.xyz" \
    --energy_key=energy --forces_key=forces --charges_key=charge \
    --E0s=average --loss=energy_forces_charges \
    --batch_size=20 --valid_batch_size=10 --eval_interval=1 \
    --energy_weight=1000 --forces_weight=100 --charges_weight=50 \
    --lr=0.001 --max_num_epochs="${MAX_NUM_EPOCHS:-1400}" --restart_latest --save_cpu
