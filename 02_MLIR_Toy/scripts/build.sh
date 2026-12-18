#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
work="$PWD/.work"
version=19.1.7
release="llvm-project-llvmorg-$version"
archive="$work/$release.tar.gz"
mkdir -p "$work"/{apt/lists/partial,apt/cache/archives/partial,debs,sdk}
printf '%s\n' 'deb [signed-by=/usr/share/keyrings/debian-archive-keyring.gpg] https://deb.debian.org/debian trixie main' > "$work/apt/sources.list"
toy_apt() {
  apt-get -o Dir::Etc::sourcelist="$work/apt/sources.list" \
    -o Dir::Etc::sourceparts=- -o Dir::State::lists="$work/apt/lists" \
    -o Dir::Cache="$work/apt/cache" "$@"
}
if [[ ! -f "$work/sdk/.ready" ]]; then
  toy_apt update
  mapfile -t packages < scripts/debian-packages.txt
  (cd "$work/debs" && toy_apt download "${packages[@]}")
  for package in "$work"/debs/*.deb; do
    dpkg-deb -x "$package" "$work/sdk"
  done
  touch "$work/sdk/.ready"
fi
if [[ ! -f "$archive" ]]; then
  curl -fsSL --retry 2 "https://codeload.github.com/llvm/llvm-project/tar.gz/refs/tags/llvmorg-$version" -o "$archive.part"
  mv "$archive.part" "$archive"
fi
printf '%s  %s\n' 59abea1c22e64933fad4de1671a61cdb934098793c7a31b333ff58dc41bff36c "$archive" | sha256sum -c -
if [[ ! -f "$work/$release/.ready" ]]; then
  tar -xzf "$archive" -C "$work" "$release/mlir/examples/toy" "$release/LICENSE.TXT"
  touch "$work/$release/.ready"
fi
if [[ ! -x "$work/tools/bin/cmake" || ! -x "$work/tools/bin/ninja" ]]; then
  python3 -m venv "$work/tools"
  "$work/tools/bin/python" -m pip --no-cache-dir install cmake==3.31.6 ninja==1.11.1.4
fi
export PATH="$work/tools/bin:$PATH"
source scripts/sdk-env.sh
cmake -S . -B "$work/build" -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_CXX_FLAGS_RELEASE='-O1 -DNDEBUG' \
  -DMLIR_DIR="$toy_sdk_lib/llvm-19/lib/cmake/mlir" \
  -DTOY_SOURCE="$work/$release/mlir/examples/toy"
cmake --build "$work/build" --parallel "${TOY_JOBS:-4}"
