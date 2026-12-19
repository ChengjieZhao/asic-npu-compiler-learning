from pathlib import Path
import sys

root = Path(sys.argv[1])
small = root / "01_operator"
rewrite = root / "02_rewrite"
large = root / "03_shape"


def check(condition, description):
    if not condition:
        raise SystemExit(f"FAIL {description}")
    print(f"PASS {description}")


check("BinOp: +" in (small / "ast.txt").read_text()
      and "toy.add" in (small / "toy.mlir").read_text()
      and "llvm.fadd" in (small / "llvm-dialect.mlir").read_text(),
      "add operator from AST to LLVM dialect")
for name, count in [("original-raw", 2), ("disabled-raw", 2),
                    ("original", 0), ("disabled", 2)]:
    ir = (rewrite / f"{name}.mlir").read_text()
    check(ir.count("toy.transpose") == count and "toy.add" in ir,
          f"{name}: {count} transposes and addition")

for directory, width in [(small, 3), (large, 4)]:
    shape = f"2x{width}xf64"
    affine = (directory / "affine.mlir").read_text()
    check(f"tensor<{shape}>" in (directory / "shaped.mlir").read_text()
          and affine.count(f"memref.alloc() : memref<{shape}>") == 3
          and f"affine.for %arg1 = 0 to {width}" in affine
          and "arith.addf" in affine and "fadd double" in (directory / "llvm.ll").read_text(),
          f"{shape} buffers, inner loop and addition")
    actual = [[float(x) for x in line.split()]
              for line in (directory / "jit.txt").read_text().splitlines() if line.strip()]
    expected = [row[:width] for row in [[11, 22, 33, 77], [44, 55, 66, 88]]]
    check(actual == expected, f"{shape} JIT output")
