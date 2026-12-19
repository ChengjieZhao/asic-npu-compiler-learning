# 03 · TVM Relax + TensorIR

**第一次来，只打开 [00 这个项目到底在做什么？](docs/00.pdf) 的前两页就够了。** 不需要装软件，也不需要先读前两个项目。

假设你做了一块能算矩阵乘法的电路。写神经网络的人交来一句“把 A 和 B 相乘”。谁负责把这句话变成机器上可以执行的一步步操作？这个工程用一台云端电脑做实验，让你看到这个过程。我们把生成的程序和它算出的数字都保存了下来。

## 讲义导航

| A4 中文 PDF | 带着这个问题读 | 实验与证据 |
|---|---|---|
| [00 这个项目到底在做什么？](docs/00.pdf) | 同一内积还有哪些实现选择？ | [完整编译流程图](docs/流程.svg) |
| [01 Python 与 TVMScript](docs/01.pdf) | 哪一行真的在算？ | [纯 Python](plain.py) · [逐行注释](docs/逐行注释.md) |
| [02 Relax](docs/02.pdf) | 变量如何连成图？ | [模型与编译](graph.py) · [导出](out/export.txt) · [图](out/relax.txt) |
| [03 展开与融合](docs/03.pdf) | 谁生成三重循环？ | [展开](out/legal.txt) · [标注](out/patterns.txt) · [分组](out/group.txt) · [融合](out/fused.txt) |
| [04 追到写回](docs/04.pdf) | 字节偏移 24 为什么对应汇编的 16？ | [调度结果](out/scheduled.txt) · [LLVM IR](out/cpu.ll) · [汇编](out/cpu.s) |
| [05 循环改写](docs/05.pdf) | 拆分怎样保证不重不漏？ | [Schedule](schedule.py) · [等价循环生成与验证](loops.py) |
| [06 并行与访存](docs/06.pdf) | 复制何时得不偿失？ | [逐轮耗时](out/schedule.log) |
| [07 脉动阵列](docs/07.pdf) | 8 次块乘如何保留部分和？ | [分块模拟](array8.py) · [角点记录](out/array8.log) |
| [08 Decoder 入门](docs/08.pdf) | 为什么遮住未来位置？ | [可运行模型](decoder.py) · [概率](out/prob.txt) |
| [09 算子与硬件](docs/09.pdf) | 新词元需要哪些历史数据？ | [算子表](mapping.tsv) · [导出图](out/decoder_export.txt) · [Relax](out/decoder_relax.txt) |
| [10 导师汇报与接口清单](docs/10.pdf) | 哪些结论可以拿去讨论芯片？ | [主模型验收](out/graph.log) · [Decoder 验收](out/decoder.log) |

![实际编译流程](docs/流程.svg)

## 云端 Linux 复现

Debian 13 x86-64，CPython 3.12.14，CPU。使用官方预编译包 PyTorch 2.10.0+cpu、apache-tvm 0.25.0.post1、apache-tvm-ffi 0.1.12。FFI 0.1.16 在此 TVM 版本加载时出现 json::Stringify 未定义符号，故明确锁定。无需 Anaconda、模型权重、GPU 或全量 LLVM 构建。实际编译的是图和张量函数。安装依赖访问 PyPI 和 PyTorch CPU 索引。全量版本见 [requirements.txt](requirements.txt)。

~~~bash
cd /workspace/asic-npu-compiler-learning/03_TVM_Relax_TensorIR
./setup.sh
RESULTS=.work/new ./run.sh
~~~

运行脚本按顺序运行 plain、graph、decoder、array8、loops、schedule，最后由 [verify.py](verify.py) 核对日志项目、规模、关键 IR 与十组时间。单独运行可用 `RESULTS=.work/new .venv/bin/python graph.py`。默认不设 RESULTS 时会更新仓库内 out 下同名样本。无需启动服务。Python 兼容性 FutureWarning 及 TVM 对 fast take 越界的警告见讲义 09，权重索引固定为 0 到 6。

## 本次验收与边界

- [纯 Python 轨迹](out/plain.log) 与手算一致。另有 68 项数值比较通过，包括主模型 8 项、Decoder 29 项、16 阶分块 1 项、[教学循环](out/loops.log) 10 项、两种规模的 TVM 调度版本 20 项。容限为绝对和相对各 1e−4。未使用模型准确率作为检查指标。
- 整段 Decoder 的 PyTorch 导出回放和 TVM CPU 各检查 14 个输出，TVM 最大绝对差 2.98e−8。单词元用 PyTorch 复用全序列前两个位置的 K、V，与最后一行误差为零。未部署完整语言模型。
- AMD EPYC 9V45 云端 CPU，TVM_NUM_THREADS=2，256 阶 float32，块边长 8。正确性调用后使用 time_evaluator 预热计时，七组每组五次。基线中位数 12.842 ms，向量化阶段 0.743 ms，最终回写调度 0.770 ms。不同运行有波动。4 阶和 256 阶各版本完整快照在 out 的 4_ 与 256_ 前缀下。loop_ 前缀是教学等价实现。实测的 CPU 数据不代表芯片性能。
- 8×8 硬件时序、带宽和 SRAM 预算为假设推导，仅分块算法在 CPU 实测。没有芯片指令、RTL 或 DMA 实机验证。

## 编辑讲义和复核来源

[源稿](book.txt) 每个 === 开始一章。@ 引入文件和可选起止行，~ 引入前后快照与调用行，$ 生成调度对照，% 生成块图，| 与 > 分别生成表格和流向图，= 排数学式，? 排自测题。打印文本来自 out。重新测量后需核对底层代码行号和正文中的本机数字再出版。运行下列命令需系统 Chromium、Noto Sans CJK SC、DejaVu Sans Mono 和 Graphviz。PDF 逐页预览渲染到 .work。
~~~bash
.venv/bin/python book.py
dot -Tsvg docs/流程.dot -o docs/流程.svg
~~~

- [TVM Relax 官方资料](https://tvm.apache.org/docs/deep_dive/relax/index.html) · [LLM 优化教程](https://tvm.apache.org/docs/how_to/tutorials/optimize_llm.html) · [TVM 源码](https://github.com/apache/tvm)。在线文档版本可能不同，本次使用 tirx、s_tir、T.sblock 和 get_sblock。
- 可在虚拟环境的 lib/python3.12/site-packages/tvm 下直接核对随 wheel 获取的 Python 源码。入口在 relax/frontend/torch/exported_program_translator.py，矩阵乘法展开规则在 relax/transform/legalize_ops/linear_algebra.py，调度接口在 s_tir/schedule/schedule.py。讲义 03 区分了源码阅读与本机生成的程序。
