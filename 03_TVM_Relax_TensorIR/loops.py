"""教学对照生成器。按实验顺序手工指定循环，独立于 TVM。"""
from common import *
tags = "base split order tile parallel vector read at write reverse".split()
A,B = np.arange(32).reshape(2,4,4)-10
for step, tag in enumerate(tags):
    order = ["i j k","i jo ji k","i jo k ji","io jo ii k ji"][min(step,3)]
    lines = ["C = np.zeros((4,4),dtype=int)"]
    if step >= 6:
        lines.append("L = np.empty_like(A)")
    if step == 6:
        lines.append("L[:] = A")
    if step >= 8:
        lines.append("D = np.zeros_like(C)")
    pad = ""
    for name in order.split():
        annotation = ""
        if step >= 4 and name == "io":
            annotation = "  # 模拟并行组，实际串行"
        if step >= 5 and name == "ji":
            annotation = "  # 模拟向量的各通道"
        lines.append(pad+f"for {name} in range({2 if len(name)==2 else 4}):"+annotation)
        pad += "    "
        if name == "io" and step >= 7:
            lines.append(pad+"L[2*io:2*io+2] = A[2*io:2*io+2]")
        if name in ("ii","ji"):
            lines.append(pad+name[0]+" = 2*"+name[0]+"o + "+name)
    dest = "D" if step >= 8 else "C"
    src = "L" if step >= 6 else "A"
    lines.append(pad+f"{dest}[i,j] += {src}[i,k]*B[k,j]")
    if step == 8:
        lines.append("C[:] = D")
    if step == 9:
        lines.extend(["        u,v = 2*io,2*jo","        C[u:u+2,v:v+2] = D[u:u+2,v:v+2]"])
    code = "\n".join(lines)
    save("loop_"+tag+".txt",code)
    scope = dict(np=np,A=A,B=B)
    exec(code,scope)  # 只运行上方本文件拼出的教学循环
    check(tag,scope["C"],A@B)
