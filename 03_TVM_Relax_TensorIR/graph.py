from common import *

A = np.array([[1,-2,0],[-1,2,3]], "float32")  # 两行输入
B = np.array([[2,0,1,-1],[1,-1,2,0],[0,2,-2,1]], "float32")  # 四列权重
bias = np.array([0,-1,1,-2], "float32")  # 按列加
Y = np.zeros((2,4), "float32")  # 给八个输出留位置
for i in range(2):  # 行
    for j in range(4):  # 列
        s = 0  # 每个点单独清零
        for k in range(3):  # 同一输出累加三项
            s += A[i,k] * B[k,j]
        Y[i,j] = max(0, s + bias[j])  # 只加一次
print(A @ B, A @ B + bias, Y, sep="\n")
check("numpy", np.maximum(A @ B + bias, 0), Y)

class Model(torch.nn.Module):  # 继承 PyTorch 模型的调用约定
    def forward(self, A, B, bias):  # 调用实例时自动传入 self
        return torch.relu(A @ B + bias)  # 先乘后加再截负

args = tuple(map(torch.from_numpy, (A,B,bias)))  # 保持位置顺序
model = Model().eval()  # 切换推理模式
check("torch", model(*args).numpy(), Y)
ep = torch.export.export(model, args)  # 捕获固定形状的图
save("export.txt", ep)
check("export", ep.module()(*args).numpy(), Y)
mod = from_exported_program(ep)  # 将导出对象翻译为 TVM 模块
save("relax.txt", mod.script())
legal = R.transform.LegalizeOps()(mod)  # 为算子生成张量程序
save("legal.txt", legal.script())
annotated = R.transform.AnnotateTIROpPattern()(legal)  # 标注运算模式
save("patterns.txt",annotated.script())
group = R.transform.FuseOps(fuse_opt_level=2)(annotated)  # 形成函数组
save("group.txt",group.script())
fused = R.transform.FuseTIR()(group)  # 合成底层函数
save("fused.txt",fused.script())
for tag, stage in zip(["input","legal","group","fused"],[mod,legal,group,fused]):
    exe = tvm.compile(stage,target="llvm")  # 编译此版本
    vm = R.VirtualMachine(exe,tvm.cpu())  # 创建执行环境
    result = vm["main"](*(tvm.runtime.tensor(a) for a in (A,B,bias)))
    value = result[0].numpy()  # 取单元素元组中的张量
    print(tag,value)
    check(tag,value,Y)

from tvm import s_tir
sch = s_tir.Schedule(fused)  # 操作同一个混合模块
mm = sch.get_sblock("matmul",func_name="fused_matmul_add_relu")
i,j,k = sch.get_loops(mm)  # 行、列、内积
jo,ji = sch.split(j,factors=[None,2])  # 四列变成两组
sch.reorder(i,jo,k,ji)  # 组内两列相邻计算
save("scheduled.txt",sch.mod.script())
exe = tvm.compile(sch.mod,target="llvm")
vm = R.VirtualMachine(exe,tvm.cpu())
got = vm["main"](*(tvm.runtime.tensor(a) for a in (A,B,bias)))[0].numpy()
print("scheduled",got,got.strides)
check("scheduled",got,Y)
cpu = exe.mod.imports[0]
save("cpu.ll",cpu.inspect_source("ll"))
save("cpu.s",cpu.inspect_source("asm"))
