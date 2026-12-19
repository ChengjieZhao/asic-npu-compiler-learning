from common import *
from tvm import te, s_tir
import platform

def experiment(n, tile):
    a = te.placeholder((n,n), name="A")  # 只声明输入规格
    b = te.placeholder((n,n), name="B")
    axis = te.reduce_axis((0,n), name="k")  # 内积范围
    c = te.compute((n,n), lambda i,j: te.sum(a[i,axis]*b[axis,j],axis=axis), name="C")
    sch = s_tir.Schedule(te.create_prim_func([a,b,c]))  # 建立可改写的循环程序
    block = sch.get_sblock("C")  # 定位输出计算块
    i,j,k = sch.get_loops(block)  # 取得外到内三重循环
    rng = np.random.default_rng(42)
    x,y = rng.uniform(-1,1,(2,n,n)).astype("float32")  # 两个固定输入
    expected = x @ y
    args = [tvm.runtime.tensor(t) for t in (x,y,np.empty_like(x))]
    def test(tag):
        save(f"{n}_{tag}.txt",sch.mod.script())  # 此时尚未运行乘法
        lib = tvm.build(sch.mod,target="llvm")  # 单个函数编译
        lib(*args)  # CPU 填充第三个数组
        check(tag,args[-1].numpy(),expected)
        if n > 8:
            timer = lib.time_evaluator("main",tvm.cpu(),number=5,repeat=7)
            ms = np.array(timer(*args).results)*1000  # 秒转毫秒
            print(tag,ms,"median_ms",np.median(ms))
    test("base")
    jo,ji = sch.split(j,factors=[None,tile])  # j 拆成组号和组内列
    test("split")
    sch.reorder(i,jo,k,ji)  # 将列放到最内
    test("order")
    io,ii = sch.split(i,factors=[None,tile])  # 行也拆开
    sch.reorder(io,jo,ii,k,ji)  # 两个组号在外
    test("tile")
    sch.parallel(io)  # 不同行组可同时运行
    test("parallel")
    sch.vectorize(ji)  # 相邻列成组处理
    test("vector")
    read = sch.cache_read(block,0,"local")  # A 的显式副本
    test("read")
    sch.compute_at(read,io)  # 在行组内准备所需行
    test("at")
    write = sch.cache_write(block,0,"local")  # 产生回写块
    test("write")
    sch.reverse_compute_at(write,jo)  # 每块完成后写回
    test("reverse")

print(platform.platform(),next(l for l in open("/proc/cpuinfo") if l.startswith("model name")))
print("threads",os.environ["TVM_NUM_THREADS"],"float32")
experiment(4,2)
experiment(256,8)
