from common import *
A = np.arange(256).reshape(16,16) % 5 - 2  # 行优先，周期五
B = np.arange(256).reshape(16,16) % 7 - 3  # 周期七
C = np.zeros_like(A)  # 这里用整数精确核对
for i in (0,8):  # 输出块首行
    for j in (0,8):  # 输出块首列
        acc = np.zeros((8,8), dtype=A.dtype)  # 保留部分和
        for k in (0,8):  # 内维分两段
            acc += A[i:i+8,k:k+8] @ B[k:k+8,j:j+8]
            print(i,j,k,"corner",acc[0,0])
        C[i:i+8,j:j+8] = acc  # 两段完成才写回
check("tile",C,A@B)
