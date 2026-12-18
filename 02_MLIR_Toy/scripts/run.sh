#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/sdk-env.sh
out="${1:-.work/results}"
mkdir -p "$out"
run() {
  local chapter="$1"
  local file="$2"
  shift 2
  # AST and MLIR dumps use stderr; JIT writes the matrix to stdout.
  ".work/build/Ch$chapter/toyc-ch$chapter" examples/pipeline.toy "$@" > "$out/$file" 2>&1
}
run 1 01-ast.txt -emit=ast
run 2 02-toy.mlir -emit=mlir
run 3 03-before.mlir -emit=mlir
run 3 03-after.mlir -emit=mlir -opt
run 4 04-before.mlir -emit=mlir
run 4 04-after.mlir -emit=mlir -opt
run 4 04-passes.txt -emit=mlir -opt --mlir-disable-threading --mlir-print-ir-after-all
run 5 05-affine.mlir -emit=mlir-affine
run 6 06-llvm-dialect.mlir -emit=mlir-llvm
run 6 06-llvm.ll -emit=llvm
run 6 06-jit.txt -emit=jit
python3 scripts/verify.py "$out" | tee "$out/checks.txt"
