#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
[[ -f ../models/model-lammps_charge.pt ]] || { echo "Export a model first (see ../models/README.md)" >&2; exit 1; }
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-1}
"${LMP:-lmp}" -k on g 1 t "$OMP_NUM_THREADS" -sf kk -i in.lammps
