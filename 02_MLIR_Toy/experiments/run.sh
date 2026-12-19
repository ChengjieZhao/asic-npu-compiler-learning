#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/sdk-env.sh
export PATH="$PWD/.work/tools/bin:$PATH"
work=$(mktemp -d "$PWD/.work/experiments-XXXXXX")
echo "Results: $work/results"
out="$work/results"
mkdir -p "$out"/{01_operator,02_rewrite,03_shape}
scripts/run.sh "$work/mul"

# Build the variant in isolation so the original compiler stays available.
cp -r .work/llvm-project-llvmorg-19.1.7/mlir/examples/toy "$work/toy"
patch -d "$work/toy" -p1 < experiments/02_rewrite/disable.patch
cmake -S . -B "$work/build" -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_CXX_FLAGS_RELEASE='-O1 -DNDEBUG' \
  -DMLIR_DIR="$toy_sdk_lib/llvm-19/lib/cmake/mlir" -DTOY_SOURCE="$work/toy"
cmake --build "$work/build" --target toyc-ch3 --parallel "${TOY_JOBS:-4}"

input=experiments/01_operator/add.toy
emit() {
  local chapter=$1 file=$2
  shift 2
  ".work/build/Ch$chapter/toyc-ch$chapter" "$input" "$@" > "$dir/$file" 2>&1
}
lower() {
  emit 4 shaped.mlir -emit=mlir -opt
  emit 5 affine.mlir -emit=mlir-affine
  emit 6 llvm.ll -emit=llvm
  emit 6 jit.txt -emit=jit
}
dir="$out/01_operator"
emit 1 ast.txt -emit=ast
emit 2 toy.mlir -emit=mlir
emit 4 before.mlir -emit=mlir
emit 6 llvm-dialect.mlir -emit=mlir-llvm
lower

dir="$out/02_rewrite"
emit 3 original-raw.mlir -emit=mlir
emit 3 original.mlir -emit=mlir -opt
variant="$work/build/Ch3/toyc-ch3"
"$variant" "$input" -emit=mlir > "$dir/disabled-raw.mlir" 2>&1
"$variant" "$input" -emit=mlir -opt > "$dir/disabled.mlir" 2>&1
cmp "$dir/original-raw.mlir" "$dir/disabled-raw.mlir"

dir="$out/03_shape"
input=experiments/03_shape/add_2x4.toy
lower
python3 experiments/check.py "$out" | tee "$out/checks.txt"
