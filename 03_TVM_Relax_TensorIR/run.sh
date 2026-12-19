#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export TVM_NUM_THREADS=2 OMP_NUM_THREADS=2 XDG_CACHE_HOME="$PWD/.cache"
export RESULTS="${RESULTS:-out}"
mkdir -p "$RESULTS"
for lab in plain graph decoder array8 loops schedule; do
    .venv/bin/python "$lab.py" | tee "$RESULTS/$lab.log"
done
.venv/bin/python verify.py
