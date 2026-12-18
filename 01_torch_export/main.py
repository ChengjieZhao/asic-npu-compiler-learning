"""在 CPU 上运行六项 torch.export 实验，并将结果写到 outputs/。"""

import csv
import json
import platform
import subprocess
import warnings
from pathlib import Path

import torch
from torch import nn
from torch.export import Dim


# __file__ 是本脚本自己的路径。以脚本所在目录为起点，
# 这样即使从仓库根目录运行，结果也会写到同一个 outputs/。
OUTPUTS = Path(__file__).resolve().parent / "outputs"
RTOL = 1e-5
ATOL = 1e-8


def describe_graph(program):
    """把导出对象的图、可读代码、参数和维度约束放在同一份文本里。"""
    # graph 保留节点类型和参数引用。graph_module.code 把同一张图表达成 Python。
    # state_dict 是按名称保存的张量。detach() 让打印的参数只显示数值。
    state_lines = []
    for name, value in program.state_dict.items():
        state_lines.append(
            f"{name}｜形状={tuple(value.shape)}｜类型={value.dtype}\n{value.detach()}"
        )
    return "\n\n".join(
        [
            "ExportedProgram（带形状和类型注解）\n"
            + "\n".join(line.rstrip() for line in str(program).splitlines()).rstrip(),
            "完整 FX 计算图\n" + str(program.graph),
            "Graph Module 代码\n" + program.graph_module.code.strip(),
            "Graph Signature\n" + str(program.graph_signature).strip(),
            "State Dict\n" + "\n".join(state_lines),
            "Range Constraints\n" + str(program.range_constraints),
        ]
    )


def analyze_graph(program, variant):
    """输入导出对象，返回按执行顺序排列的节点信息，供表格和示意图使用。"""
    # 按占位节点名称查图签名。图签名知道哪些张量来自模型，
    # 哪些由调用者提供。根据名称前缀猜身份会漏掉其他命名方式。
    input_specs = {spec.arg.name: spec for spec in program.graph_signature.input_specs}
    rows = []
    for node in program.graph.nodes:
        state_name = ""
        operator = ""
        if node.op == "placeholder":
            spec = input_specs[node.name]
            role = {"PARAMETER": "模型参数", "USER_INPUT": "用户输入"}[spec.kind.name]
            state_name = spec.target or ""
        elif node.op == "output":
            role = "输出"
        else:
            role = "计算算子"
            operator = str(node.target)

        # meta 是节点的附加信息。val 带有形状和类型，可读取它们来检查图，
        # 不必为每个节点准备真实数据。return 节点本身不计算，沿输入取返回值信息。
        value_nodes = node.all_input_nodes if node.op == "output" else [node]
        shapes, dtypes = [], []
        for value_node in value_nodes:
            value = value_node.meta.get("val")
            if isinstance(value, torch.Tensor):
                shapes.append(str(tuple(value.shape)))
                dtypes.append(str(value.dtype))

        # 一条依赖边从生产张量的节点指向使用它的节点。
        # all_input_nodes 给出直接上游，users 给出直接下游。args 保留实参顺序。
        rows.append(
            {
                "图": variant,
                "节点名称": node.name,
                "节点类型": node.op,
                "算子名称": operator,
                "输入节点": ", ".join(source.name for source in node.all_input_nodes),
                "下游节点": ", ".join(consumer.name for consumer in node.users),
                "输出形状": "; ".join(shapes),
                "数据类型": "; ".join(dtypes),
                "节点身份": role,
                "State Dict 键": state_name,
                "节点实参": str(node.args),
                "关键字实参": str(node.kwargs),
            }
        )
    return rows


def write_operator_table(rows):
    # CSV 是以逗号分隔字段的表格。DictWriter 会给含有逗号的形状加引号，
    # 让表格软件把 (2, 4) 读成一个单元格。UTF-8 签名帮助软件识别中文。
    with (OUTPUTS / "operator_table.csv").open("w", encoding="utf-8-sig", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def draw_graph(program, rows):
    """把静态图的实际节点和依赖转成 Graphviz 描述，输出 PNG。"""
    colors = {
        "模型参数": ("Parameter", "#DBEAFE"),
        "用户输入": ("User input", "#CCFBF1"),
        "计算算子": ("ATen operator", "#FEF3C7"),
        "输出": ("Return", "#EDE9FE"),
    }
    # DOT 是 Graphviz 接收的文本格式。这里的箭头直接来自 FX 节点依赖，
    # 因此图里展示的是实际导出拓扑。图中返回框描述被返回的张量。
    lines = [
        "digraph export_graph {",
        '  graph [rankdir=LR, bgcolor="white", pad=0.25, nodesep=0.22, ranksep=0.46, dpi=160];',
        '  node [shape=box, style="rounded,filled", fontname="DejaVu Sans",'
        ' fontsize=12, color="#94A3B8", fontcolor="#0F172A", margin="0.19,0.13"];',
        '  edge [color="#64748B", arrowsize=0.75];',
    ]
    for row in rows:
        role, color = colors[row["节点身份"]]
        name = row["节点名称"]
        target = row["算子名称"] or row["State Dict 键"] or role
        shape = row["输出形状"]
        dtype = row["数据类型"]
        label = f"{name}\n{target}\n{shape}  {dtype}"
        lines.append(f'  "{name}" [label={json.dumps(label)}, fillcolor="{color}"];')

    for node in program.graph.nodes:
        for source in node.all_input_nodes:
            lines.append(f'  "{source.name}" -> "{node.name}";')
    lines.append("}")
    # subprocess 运行外部命令。input 是交给 dot 的文本。
    # check=True 让绘图失败时立即报错，避免把失败记成成功。
    subprocess.run(
        ["dot", "-Tpng", "-o", str(OUTPUTS / "computation_graph.png")],
        input="\n".join(lines),
        text=True,
        check=True,
    )


def compare(label, original, exported):
    """比较两个张量并返回真实数值、误差和通过状态。"""
    # allclose 用容差逐元素比较。这里让原始输出作为参考值。
    # 差值逐项取绝对值，再取最大值。item() 把单元素张量变成 Python 数值。
    same_shape = original.shape == exported.shape
    close = same_shape and torch.allclose(exported, original, rtol=RTOL, atol=ATOL)
    max_error = (original - exported).abs().max().item() if same_shape else float("nan")
    result = (
        f"[{label}]\n"
        f"原始输出 {tuple(original.shape)}\n{original}\n"
        f"导出输出 {tuple(exported.shape)}\n{exported}\n"
        f"torch.allclose = {close}（rtol={RTOL:g}, atol={ATOL:g}）\n"
        f"最大绝对误差 = {max_error:.9g}"
    )
    return result, close


def expect_rejection(label, exported_module, sample, expected_fragment):
    """实际调用导出模型，保留可定位到目标维度的错误。"""
    # try 中执行真实推理。只有错误包含对应约束的提示，测试才算通过。
    # 如果调用意外成功，也保留输出，方便定位 PyTorch 行为变化。
    prefix = f"[{label}]\n实际输入形状 = {tuple(sample.shape)}"
    try:
        output = exported_module(sample)
    except (AssertionError, RuntimeError, ValueError) as error:
        matched = expected_fragment in str(error)
        return f"{prefix}\n{type(error).__name__}: {error}\n形状拒绝符合预期 = {matched}", matched
    return f"{prefix}\n实际调用成功，输出为\n{output}\n形状拒绝符合预期 = False", False


def run(report):
    """按实验顺序执行。report 同时把文字交给终端和运行日志。"""
    report(
        "环境\n"
        f"系统 = {platform.freedesktop_os_release()['PRETTY_NAME']}（{platform.machine()}）\n"
        f"Python = {platform.python_version()}\n"
        f"PyTorch = {torch.__version__}\n"
        f"Graphviz = {subprocess.check_output(['dot', '-V'], stderr=subprocess.STDOUT, text=True).strip()}"
    )

    # 实验 1。固定种子以后，再创建随机初始化的网络和输入。
    # Sequential 会按括号内的层顺序计算。eval() 切换到推理模式。
    # dtype 指定 32 位浮点数。所有张量和参数都明确放在 CPU 上。
    torch.manual_seed(42)
    torch.set_num_threads(1)
    torch.set_printoptions(precision=7, sci_mode=False)
    device = torch.device("cpu")
    model = nn.Sequential(
        nn.Linear(4, 3, device=device, dtype=torch.float32),
        nn.ReLU(),
    ).eval()
    x = torch.randn(2, 4, device=device, dtype=torch.float32)

    # no_grad() 只在缩进的代码内关闭梯度记录。本实验只看前向计算。
    # model[0] 取第一层。单独执行它可以看到 ReLU 之前的张量。
    with torch.no_grad():
        middle = model[0](x)
        y_original = model(x)
    if y_original.shape != (2, 3):
        raise RuntimeError(f"实验 1 输出形状异常：{tuple(y_original.shape)}")
    report(
        "实验 1｜原始模型（CPU，种子 42，单线程）\n"
        f"{model}\n"
        f"输入 x {tuple(x.shape)}\n{x}\n"
        f"权重 W {tuple(model[0].weight.shape)}\n{model[0].weight.detach()}\n"
        f"偏置 b {tuple(model[0].bias.shape)}\n{model[0].bias.detach()}\n"
        f"中间值 Linear(x) {tuple(middle.shape)}\n{middle}\n"
        f"最终输出 ReLU(Linear(x)) {tuple(y_original.shape)}\n{y_original}"
    )

    # 实验 2。export 读取模型与一组示例实参，返回 ExportedProgram。
    # (x,) 是只有一个元素的元组，逗号表示这里是实参列表。
    # 未提供 dynamic_shapes，示例输入的两个维度都固定下来。
    ep = torch.export.export(model, (x,))
    static_text = describe_graph(ep)
    (OUTPUTS / "static_graph.txt").write_text(static_text + "\n", encoding="utf-8")
    report("实验 2｜静态导出\n" + static_text)

    # 实验 3。让分析表与示意图使用图里实际出现的节点。
    # 动态图分析行在实验 5 追加，方便横向比较形状。
    static_rows = analyze_graph(ep, "静态")
    write_operator_table(static_rows)
    draw_graph(ep, static_rows)
    report(f"实验 3｜从静态图提取 {len(static_rows)} 个节点，已生成 CSV 和 PNG")

    # 实验 4。module() 把图和权重配成可调用模块，只需要传用户输入 x。
    # 原始输出在实验 1 已经计算。这里比较同一份 x 的两条推理路径。
    verification = []
    checks = []
    static_module = ep.module()
    with torch.no_grad():
        y_exported = static_module(x)
    result, passed = compare("实验 4｜静态 Batch=2", y_original, y_exported)
    verification.append(result)
    checks.append(passed)
    report(result)

    # 实验 5。动态形状只开放第 0 维，也就是 Batch。
    # {0: batch} 是把轴编号 0 映射到符号 batch 的字典。
    # 外层元组按位置对应 (x,) 中的实参，未列出的第 1 维仍固定为 4。
    report("实验 5｜静态与动态输入测试")
    x4 = torch.randn(4, 4, device=device, dtype=torch.float32)
    with torch.no_grad():
        result, passed = expect_rejection(
            "实验 5｜静态 Batch=4", static_module, x4, "input.size()[0] == 2"
        )
    verification.append(result)
    checks.append(passed)
    report(result)

    batch = Dim("batch", min=2, max=8)
    ep_dynamic = torch.export.export(
        model,
        (x,),
        dynamic_shapes=({0: batch},),
    )
    dynamic_text = describe_graph(ep_dynamic)
    (OUTPUTS / "dynamic_graph.txt").write_text(dynamic_text + "\n", encoding="utf-8")
    (OUTPUTS / "graph_signature.txt").write_text(
        f"静态 Graph Signature\n{str(ep.graph_signature).strip()}\n\n"
        f"动态 Graph Signature\n{str(ep_dynamic.graph_signature).strip()}\n",
        encoding="utf-8",
    )
    report("实验 5｜动态导出\n" + dynamic_text)
    write_operator_table(static_rows + analyze_graph(ep_dynamic, "动态"))

    # Batch=2 重用 x，Batch=4 重用静态失败的 x4。
    # 每轮在同一个 sample 上分别调用原始模型和动态导出模块。
    dynamic_module = ep_dynamic.module()
    x8 = torch.randn(8, 4, device=device, dtype=torch.float32)
    x9 = torch.randn(9, 4, device=device, dtype=torch.float32)
    with torch.no_grad():
        for sample in (x, x4, x8):
            result, passed = compare(
                f"实验 5｜动态 Batch={sample.shape[0]}",
                model(sample),
                dynamic_module(sample),
            )
            verification.append(result)
            checks.append(passed)
            report(result)

        result, passed = expect_rejection(
            "实验 5｜动态 Batch=9", dynamic_module, x9, "<= 8"
        )
    verification.append(result)
    checks.append(passed)
    report(result)

    # 实验 6。将静态 ExportedProgram 保存为 .pt2，再从文件读取。
    # 新 module() 的计算和参数来自重新加载的对象。使用同一个 x 验证。
    model_path = OUTPUTS / "exported_model.pt2"
    torch.export.save(ep, model_path)
    # record=True 把加载期间的警告放到列表里，便于随结果保存。
    with warnings.catch_warnings(record=True) as load_warnings:
        loaded = torch.export.load(model_path)
    for warning in load_warnings:
        warning_text = f"实验 6｜加载警告\n{warning.category.__name__}: {warning.message}"
        verification.append(warning_text)
        report(warning_text)
    with torch.no_grad():
        y_loaded = loaded.module()(x)
    result, passed = compare("实验 6｜静态 .pt2 重新加载 Batch=2", y_original, y_loaded)
    verification.append(result)
    checks.append(passed)
    report(result)
    report(f"模型文件 = {model_path.name}，大小 = {model_path.stat().st_size} 字节")

    # all(checks) 要求所有数值对比和两项形状拒绝都通过。
    # 保存每一项结果，最后才决定进程是成功退出还是报告失败。
    summary = f"验收｜{sum(checks)}/{len(checks)} 项数值及形状检查通过"
    (OUTPUTS / "verification_results.txt").write_text(
        "\n\n".join([*verification, summary]) + "\n", encoding="utf-8"
    )
    report(summary)
    if not all(checks):
        raise RuntimeError("存在未通过的验收项，请检查 verification_results.txt")


if __name__ == "__main__":
    # 直接执行脚本时进入这里。先创建输出目录，再把每段文字同时
    # 打印到终端并写入日志。with 结束时会关闭日志文件。
    OUTPUTS.mkdir(exist_ok=True)
    with (OUTPUTS / "run_log.txt").open("w", encoding="utf-8") as log:
        def report(message):
            print(message, end="\n\n")
            if log.tell():
                log.write("\n")
            log.write(message + "\n")
            log.flush()

        run(report)
