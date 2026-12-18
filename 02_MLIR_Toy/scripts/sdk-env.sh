# Source from the project root.
toy_sdk_lib="$PWD/.work/sdk/usr/lib"
export LD_LIBRARY_PATH="$toy_sdk_lib/llvm-19/lib:$toy_sdk_lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
