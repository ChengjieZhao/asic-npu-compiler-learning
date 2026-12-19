from common import *

def norm(x):
    power = (x*x).mean(-1, keepdim=True)  # 每行平方均值，保留末轴
    return x * torch.rsqrt(power + 1e-5)  # 增益固定为全一

def rotate(x, c, s):
    u = x[..., :1]  # 每个头的第一个坐标
    v = x[..., 1:]  # 第二个坐标
    return torch.cat((u*c-v*s, u*s+v*c), -1)  # 二维旋转

class Layer(torch.nn.Module):
    def forward(self, x, w, c, s, mask):
        h = norm(x)  # 注意力前归一化
        def project(weight):
            z = h @ weight  # 每个词元得到四个数
            return z.reshape(1,3,2,2).transpose(1,2)  # 分头，交换序列与头轴
        q = rotate(project(w[0]), c, s)  # 查询带位置
        k = rotate(project(w[1]), c, s)  # 键带位置
        v = project(w[2])  # 值保持原坐标
        score = (q @ k.transpose(-1,-2)) / (2**0.5)  # 每一对位置的相似度
        prob = torch.softmax(score + mask, -1)  # 每行归一成概率
        ctx = prob @ v  # 用概率加权值
        merged = ctx.transpose(1,2).reshape(1,3,4)  # 同一位置的头拼回一行
        r = x + merged @ w[3]  # 输出投影和残差
        t = norm(r)  # 第二次归一化
        gate = t @ w[4]  # 门控支路
        up = t @ w[5]  # 内容支路
        mix = gate * torch.sigmoid(gate) * up  # SwiGLU
        y = r + mix @ w[6]  # 下投影和第二条残差
        return y, h, q, k, v, score, prob, ctx, merged, r, t, gate, up, mix

table = torch.tensor([[1.,0,-1,2],[0,2,1,-1],[1,-1,0,1]])  # 三行词表
x = table[torch.tensor([[0,1,2]])]  # 一条三词序列
p = torch.arange(3.).reshape(1,1,3,1)  # 位置沿第三轴变化
mask = torch.full((3,3), -torch.inf).triu(1)  # 仅上三角为负无穷
w = torch.stack([torch.eye(4).roll(i%4,1)*(1+i//4)/2 for i in range(7)])  # 固定移位矩阵
args = (x,w,p.cos(),p.sin(),mask)
layer = Layer().eval()
ref = layer(*args)  # 实际执行所有算子
names = "y h q k v score prob ctx merged r t gate up mix".split()
for name, value in zip(names,ref):
    save(name+".txt", value.numpy())
assert torch.equal(ref[6].triu(1), torch.zeros_like(ref[6]))
ep = torch.export.export(layer,args)  # 导出含观测点的图
save("decoder_export.txt",ep)
def verify(label, got):
    assert len(got) == len(ref)
    for key, a, b in zip(names,got,ref):
        check(label+" "+key, a.numpy(), b.numpy())
verify("export",ep.module()(*args))
mod = from_exported_program(ep)  # 解析导出的算子
save("decoder_relax.txt",mod.script())
vm = R.VirtualMachine(tvm.compile(mod,target="llvm"),tvm.cpu())
verify("TVM",vm["main"](*(tvm.runtime.tensor(a.numpy()) for a in args)))

# 只算第 3 个位置，用前两个位置的 K、V 模拟上一轮留下的缓存。
old_k, old_v = ref[3][:,:,:2], ref[4][:,:,:2]
token = x[:,2:3]  # 长度为一，保留序列维
def one(index):
    return (norm(token) @ w[index]).reshape(1,1,2,2).transpose(1,2)
cos,sin = p[:,:,2:].cos(),p[:,:,2:].sin()
query = rotate(one(0),cos,sin)
keys = torch.cat((old_k,rotate(one(1),cos,sin)),2)
values = torch.cat((old_v,one(2)),2)
weights = torch.softmax(query @ keys.transpose(-1,-2) / (2**0.5),-1)
row = (weights @ values).transpose(1,2).reshape(1,1,4)
res = token + row @ w[3]
state = norm(res)
g = state @ w[4]
last = res + (g*torch.sigmoid(g)*(state @ w[5])) @ w[6]
check("decode",last.numpy(),ref[0][:,2:].numpy())
print("decode",last)
z = ref[1] @ w[0]  # 重建分头前的投影
view = z.reshape(1,3,2,2).transpose(1,2)
for a,b in [(z,view),(ref[7],ref[8])]:
    print("strides",a.stride(),b.stride(),"same start",a.data_ptr()==b.data_ptr())
