# Toy 三个对照实验

在 Debian 13 x86-64 上用 LLVM/MLIR 19.1.7 运行。三个实验共用同一份 2×3 加法程序。下面的链接直接指向本次运行保存的文件。

## 1 · 把乘法换成加法

对照 [原始乘法](../examples/pipeline.toy) 和 [加法输入](01_operator/add.toy)。从 [AST](01_operator/ast.txt) 的 BinOp 开始，依次找到 [toy.add](01_operator/toy.mlir)、[arith.addf](01_operator/affine.mlir)、[llvm.fadd](01_operator/llvm-dialect.mlir) 和 [fadd double](01_operator/llvm.ll)。右下角的 6 × 60 = 360 变成 6 + 60 = 66。

[乘法基线产物](../outputs) · [加法 JIT 输出](01_operator/jit.txt) · [Chapter 4 优化前](01_operator/before.mlir) · [优化后](01_operator/shaped.mlir)

## 2 · 禁用双转置消除规则

对 Toy 源码副本应用 [C++ 补丁](02_rewrite/disable.patch)，注释掉规则注册语句，单独重编 Chapter 3。两版都读取实验一的加法输入。

| 参数 | 原版转置数 | 修改版转置数 |
|---|---:|---:|
| 关闭优化 | [2](02_rewrite/original-raw.mlir) | [2](02_rewrite/disabled-raw.mlir) |
| 开启 -opt | [0](02_rewrite/original.mlir) | [2](02_rewrite/disabled.mlir) |

关闭优化时两份 IR 逐字节相同。开启优化后对照 transform 的函数体，观察 toy.add 的左输入分别来自函数参数和第二次转置。

## 3 · 给两个输入各加一列

比较 [2×3 循环](01_operator/affine.mlir) 与 [2×4 循环](03_shape/affine.mlir)。外层都是两行，内层从三列增加到四列。两版 LLVM IR 中输出下标分别为 3i+j 和 4i+j。坐标 (1,2) 的结果都是 66，相对输出基址的字节偏移从 40 变成 48。

| 根据 IR 推算 | 2×3 | 2×4 |
|---|---:|---:|
| 三个 f64 缓冲区总容量 | 144 B | 192 B |
| 浮点加法次数 | 6 | 8 |
| 计算循环逻辑读写量 | 96 B 读 + 48 B 写 | 128 B 读 + 64 B 写 |

每个元素读两个 f64、写一个 f64。统计范围只含加法循环，实际 DRAM 流量需另行测量。

[新输入](03_shape/add_2x4.toy) · [形状推导](03_shape/shaped.mlir) · [LLVM IR](03_shape/llvm.ll) · [JIT 输出](03_shape/jit.txt)

## 复现

按 [工程说明](../README.md) 准备依赖，另需 patch 命令。在 02_MLIR_Toy 目录执行以下命令。

~~~bash
./scripts/build.sh
./experiments/run.sh
~~~

脚本先运行原工程的乘法验收，再测试加法、优化规则和尺寸变化。终端首行给出新结果目录，位于 .work 下。乘法结果保存在该目录旁的 mul 子目录。实验二使用临时构建目录。

[复现脚本](run.sh) · [检查代码](check.py) · [本次验收](checks.txt)
