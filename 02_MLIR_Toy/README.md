# 02 · MLIR Toy Tutorial（Chapter 1–6）

[三个对照实验与实测结果](experiments/README.md)

在 Codex 云端 Linux 上构建官方 Toy 的六个独立驱动，用同一个逐元素乘法程序走完 AST、Toy dialect、优化、Affine 循环、LLVM IR 和 CPU JIT。示例输入见 [pipeline.toy](examples/pipeline.toy)。

- [中文学习讲义 PDF](docs/学习讲义.pdf) · [Markdown 源稿](docs/学习讲义.md)
- [带中文逐行注释的源码摘录](notes/关键源码逐行阅读.md)
- [汇报概览](docs/汇报概览.md) · [编译流程图 PDF](docs/编译流程.pdf) · [SVG](docs/编译流程.svg)

## 在 Codex 云端复现

验证平台为 Debian 13（x86-64）、GCC 14.2、Python 3.12。脚本需要 Python venv、GCC/G++、APT、dpkg-deb、curl、tar 和 Debian 信任密钥。云端需允许 Debian 镜像、PyPI 和 GitHub codeload 下载。依赖安装和构建都在工程的 .work/ 目录，无需 sudo 或 Anaconda。

~~~bash
cd /workspace/asic-npu-compiler-learning/02_MLIR_Toy
./scripts/build.sh
./scripts/run.sh
~~~

首次运行从签名验证过的 Debian 13 软件包索引下载锁定版本，解包 LLVM/MLIR 19.1.7 的预编译开发库和工具。CMake 3.31.6 与 Ninja 1.11.1.4 放进工程的虚拟环境。脚本获取官方 llvmorg-19.1.7 tag 压缩包并校验 SHA-256，提取 Toy 和许可证。CMake 复用上游各章的目标声明与 TableGen 指令，只编译 Toy 的 C++ 驱动及其生成代码。Debian 包版本见 [锁定列表](scripts/debian-packages.txt)。如果镜像不再提供锁定版本，需要从 Debian 的可信归档获取对应版本。脚本会在下载失败时退出。

默认并行度为 4，可用 TOY_JOBS=2 ./scripts/build.sh 降低内存占用。当前云端已实测 CMake 的可选 FFI、LibEdit、LibXml2 探测提示不妨碍六个目标构建和 JIT。运行脚本把新结果写入 .work/results/，并检查产物和执行结果。可传入新目录来保存另一组结果，例如 ./scripts/run.sh .work/another-run。仓库里的 outputs/ 是实际运行留存的样本，编译中间文件、工具链和上游下载文件由 .gitignore 排除。

单章运行示例（在工程根目录执行）

~~~bash
source scripts/sdk-env.sh
.work/build/Ch1/toyc-ch1 examples/pipeline.toy -emit=ast
.work/build/Ch2/toyc-ch2 examples/pipeline.toy -emit=mlir
.work/build/Ch3/toyc-ch3 examples/pipeline.toy -emit=mlir -opt
.work/build/Ch4/toyc-ch4 examples/pipeline.toy -emit=mlir -opt
.work/build/Ch5/toyc-ch5 examples/pipeline.toy -emit=mlir-affine
.work/build/Ch6/toyc-ch6 examples/pipeline.toy -emit=mlir-llvm
.work/build/Ch6/toyc-ch6 examples/pipeline.toy -emit=llvm
.work/build/Ch6/toyc-ch6 examples/pipeline.toy -emit=jit
~~~

## 实际运行产物

| 章 | 观察点 | 产物 |
|---|---|---|
| 1 | return 包含乘法与两层转置 | [AST](outputs/01-ast.txt) |
| 2 | Toy 操作、SSA 值、无秩形参和调用结果 | [Toy MLIR](outputs/02-toy.mlir) |
| 3 | 两条 transpose 被消除，mul 和调用保留 | [优化前](outputs/03-before.mlir) · [优化后](outputs/03-after.mlir) |
| 4 | 调用消失，乘法结果获得 2×3 形状 | [优化前](outputs/04-before.mlir) · [逐 Pass](outputs/04-passes.txt) · [优化后](outputs/04-after.mlir) |
| 5 | 两层循环、标量乘法、显式分配与释放 | [混合 dialect MLIR](outputs/05-affine.mlir) |
| 6 | 地址计算、控制流与 printf，CPU 打印 2×3 结果 | [LLVM dialect](outputs/06-llvm-dialect.mlir) · [LLVM IR](outputs/06-llvm.ll) · [JIT 输出](outputs/06-jit.txt) |

自动验收为 [7 项工程检查](outputs/checks.txt)，覆盖上述运行路径。讲义中的 TableGen 规则解读、降级实现解释与 ASIC NPU 延伸包含源码分析和设计推演，范围以讲义标注为准。

官方教程和本工程选定的上游版本分别见 [Toy Tutorial](https://mlir.llvm.org/docs/Tutorials/Toy/) 与 [LLVM 19.1.7 源码](https://github.com/llvm/llvm-project/tree/llvmorg-19.1.7/mlir/examples/toy)。
