# 01 · PyTorch torch.export 工程实践

用 CPU 运行 `Linear(4, 3) → ReLU`，把模型导出为 ATen（PyTorch 的底层张量运算库）算子图，并验证原模型、静态导出、动态导出和重新加载后的输出。这里完成到编译器的模型导入端，产物是图、参数、形状约束和验证记录。

## 先读什么

1. [学习讲义（中文 A4 PDF）](docs/学习讲义.pdf) 按程序顺序说明六项实验、Python 写法和实际结果。
2. [计算图](outputs/computation_graph.png) 与 [节点表](outputs/operator_table.csv) 对照查看算子、参数和依赖。
3. [验证结果](outputs/verification_results.txt) 查看完整的比较张量和两条实际形状错误。
4. [汇报概览](docs/汇报概览.md) 用于汇报前复习。需要复现时读下面的命令和 [main.py](main.py)。

## 在 Codex 云端复现

实测环境为 Debian GNU/Linux 13（x86_64）、Python 3.12.14、PyTorch `2.10.0+cpu`、Graphviz `dot` 2.42.4。实验使用 CPU、单线程、随机种子 42 和 `torch.float32`。本次云端已有 Python、`venv` 和 Graphviz，PyTorch 与其他 Python 依赖装入了项目独立环境。依赖的直接与传递版本见 [requirements.txt](requirements.txt)。

在 Codex 云端的终端中，从**包含 `01_torch_export` 的仓库根目录**逐行输入下列命令。命令不包含终端提示符。每行运行成功后继续下一行。

```bash
cd 01_torch_export
python3 --version
dot -V
python3 -m venv .venv
.venv/bin/python -m pip --no-cache-dir install -r requirements.txt
.venv/bin/python -m pip --no-cache-dir check
mkdir -p .cache
XDG_CACHE_HOME="$PWD/.cache" .venv/bin/python main.py
```

- `cd` 进入项目目录。前两个版本命令用来确认 Python 3.12 和 Graphviz 可用。若终端提示 `dot: command not found`，需要在该云端环境配置中安装系统包 `graphviz`。
- `venv` 建立独立 Python 环境。`.venv/bin/python` 明确指定运行该环境的 Python，无需先激活。安装会访问 PyPI 和 PyTorch 的 CPU 软件包索引。
- `mkdir -p .cache` 给字体缓存准备可写目录。`XDG_CACHE_HOME` 只对这一条运行命令生效。
- 运行时终端会打印模型、图、实测结果和加载提示，程序覆盖 `outputs/` 中相应文件。看到 `验收｜7/7 项数值及形状检查通过` 即表示全部预期检查通过。任何验收项失败会令程序以非零状态退出。
- `outputs/` 内是本次已验证、已保留的结果。`.venv/`、`.cache/` 和 Python 字节码由本目录的 `.gitignore` 排除。阅读已生成的 PDF 和 PNG 无需安装实验依赖。

### 实测验收

| 路径 | 实际结果 | 最大绝对误差 |
| --- | --- | ---: |
| 静态导出，Batch=2 | 输出 `(2, 3)`，`allclose=True` | 0 |
| 静态导出，Batch=4 | `AssertionError: Guard failed: input.size()[0] == 2` | — |
| 动态导出，Batch=2 | 输出 `(2, 3)`，`allclose=True` | 0 |
| 动态导出，Batch=4 | 输出 `(4, 3)`，`allclose=True` | 0 |
| 动态导出，Batch=8 | 输出 `(8, 3)`，`allclose=True` | 0 |
| 动态导出，Batch=9 | `AssertionError: Guard failed: input.size()[0] <= 8` | — |
| 重新加载静态 `.pt2`，Batch=2 | 输出 `(2, 3)`，`allclose=True` | 0 |

`torch.export.export(model, (x,))`、`Dim`、`dynamic_shapes`、`save` 和 `load` 都按 PyTorch 2.10 的文档调用。代码按这次实际的 `AssertionError` 和维度检查文字核对形状错误。静态范围字典为 `{}`，固定形状仍在输入检查中生效。动态范围字典这次为 `{s31: VR[2, 8]}`，其中 `s31` 是内部符号名，复用时应读取形状元数据与约束。PyTorch 加载归档时发出关于底层缓冲区可写性的 `UserWarning`，已原样记录，随后的推理通过。

## 文件与复用

| 文件 | 内容 |
| --- | --- |
| [main.py](main.py) | 中文注释的六项实验与图、表生成逻辑 |
| [requirements.txt](requirements.txt) | 经验证的 Python 依赖锁定版本 |
| [outputs/run_log.txt](outputs/run_log.txt) | 从模型初始化到验收的完整终端记录 |
| [outputs/static_graph.txt](outputs/static_graph.txt) · [outputs/dynamic_graph.txt](outputs/dynamic_graph.txt) | 两个导出程序、完整计算图、可读代码、签名、实际参数和范围约束 |
| [outputs/graph_signature.txt](outputs/graph_signature.txt) | 两种导出的输入、参数和输出身份 |
| [outputs/operator_table.csv](outputs/operator_table.csv) · [outputs/computation_graph.png](outputs/computation_graph.png) | 静态和动态各 6 个节点的表格，以及由静态图节点生成的示意图 |
| [outputs/verification_results.txt](outputs/verification_results.txt) | 成功用例数值、最大误差、越界错误和加载警告 |
| [outputs/exported_model.pt2](outputs/exported_model.pt2) | 静态、CPU、`float32` 的 `ExportedProgram`，本例输入形状为 `(2, 4)` |
| [docs/学习讲义.pdf](docs/学习讲义.pdf) · [docs/汇报概览.md](docs/汇报概览.md) | 顺序讲解和汇报复习材料 |

后续云端任务可在同版本 PyTorch 中调用 `torch.export.load("outputs/exported_model.pt2")`，再以 `ep.module()(x)` 运行，或通过 `ep.graph`、`ep.graph_signature`、`ep.state_dict` 和 `ep.range_constraints` 读取编译前端所需信息。保存的是静态版本。动态版本可用 `main.py` 中的 `Dim` 配置重建，文本和节点信息已保存。跨 PyTorch 版本复用时重新验证导出格式及数值。按官方文档，仅对可信的 `.pt2` 文件使用 `torch.export.load`。

## 官方资料

- [PyTorch 官方 torch.export 教程](https://docs.pytorch.org/tutorials/intermediate/torch_export_tutorial.html)
- [PyTorch 2.10 torch.export API](https://docs.pytorch.org/docs/2.10/user_guide/torch_compiler/export/api_reference.html)
- [PyTorch 版本与 CPU 安装方式](https://pytorch.org/get-started/previous-versions/)
