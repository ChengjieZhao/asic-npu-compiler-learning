"""Check the observed chapter artifacts and the numeric JIT result."""

from pathlib import Path
import sys

out = Path(sys.argv[1])


def read(filename):
    return (out / filename).read_text()


def check(condition, message):
    if not condition:
        raise SystemExit(f"FAIL {message}")
    print(f"PASS {message}")


ast = read("01-ast.txt")
check("transform" in ast and "transpose" in ast, "Ch1 AST has function and transpose")
toy = read("02-toy.mlir")
check("toy.generic_call" in toy and "tensor<*xf64>" in toy, "Ch2 Toy call has unranked result")
check(read("03-before.mlir").count("toy.transpose") == 2
      and "toy.transpose" not in read("03-after.mlir")
      and "toy.mul" in read("03-after.mlir"), "Ch3 removes two transposes and retains multiply")
shaped = read("04-after.mlir")
check("toy.generic_call" in read("04-before.mlir")
      and "toy.generic_call" not in shaped and "@transform" not in shaped
      and any("toy.mul" in line and "tensor<2x3xf64>" in line for line in shaped.splitlines()),
      "Ch4 inlines transform and infers the multiply result type")
affine = read("05-affine.mlir")
check(all(op in affine for op in ("affine.for", "memref.alloc", "arith.mulf", "toy.print"))
      and "toy.mul" not in affine, "Ch5 lowers multiply while keeping Toy print")
llvm_dialect = read("06-llvm-dialect.mlir")
llvm_ir = read("06-llvm.ll")
check("llvm.func" in llvm_dialect and "toy.print" not in llvm_dialect
      and "define void @main" in llvm_ir and "fmul double" in llvm_ir,
      "Ch6 emits LLVM dialect and LLVM IR")
actual = [[float(value) for value in row.split()] for row in read("06-jit.txt").splitlines() if row.strip()]
expected = [[10, 40, 90], [160, 250, 360]]
check(actual == expected, "Ch6 JIT prints the expected 2 x 3 matrix")
