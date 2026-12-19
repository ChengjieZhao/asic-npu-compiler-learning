"""用 Python 内置列表和整数独立核对，不导入任何数组库。"""
A = [[1,-2,0],[-1,2,3]]  # 第一个下标选行
B = [[2,0,1,-1],[1,-1,2,0],[0,2,-2,1]]  # 第二个下标选列
bias = [0,-1,1,-2]  # 同一列共用一个数
Y = []  # 暂无任何行
for i in range(2):  # 每次开始新的一行
    row = []  # 存本行已经算完的列
    for j in range(4):  # 当前输出列
        total = 0  # 每一列都要重新开始
        for k in range(3):  # 依次取三个乘积
            term = A[i][k] * B[k][j]  # 从行、列取一对数
            total += term  # 更新部分和
            if i == 1 and j == 2:  # 只追踪选定元素
                print(k, term, total)  # 归约位置、乘积和当前和
        row.append(max(0,total+bias[j]))  # 行尾添加一个结果
    Y.append(row)  # 收集完成的一行
print(Y)  # 打印完整答案
assert Y == [[0,1,0,0],[0,3,0,2]]  # 和纸上答案比
