#!/bin/bash
set -eu
cd "$(dirname "$0")"
python3 -m venv .venv
.venv/bin/python -m pip install --timeout 180 --extra-index-url https://download.pytorch.org/whl/cpu -r requirements.txt
.venv/bin/python -m pip check
