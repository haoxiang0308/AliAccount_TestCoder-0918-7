# 生成一个随机命名的.jl文件来演示Julia中矩阵的创建和转置操作

# 创建一个3x3的矩阵
A = [1 2 3; 4 5 6; 7 8 9]
println("原始矩阵 A:")
display(A)

# 对矩阵进行转置操作
A_transpose = transpose(A)  # 或者可以使用 A'
println("\n转置后的矩阵 A':")
display(A_transpose)

# 创建一个非对称矩阵示例
B = [1 2 3 4; 5 6 7 8]
println("\n原始矩阵 B (2x4):")
display(B)

# 转置非对称矩阵
B_transpose = B'
println("\n转置后的矩阵 B' (4x2):")
display(B_transpose)

# 使用随机数创建矩阵
C = rand(3, 4)  # 创建一个3x4的随机矩阵
println("\n随机矩阵 C (3x4):")
display(C)

# 转置随机矩阵
C_transpose = transpose(C)
println("\n转置后的随机矩阵 C' (4x3):")
display(C_transpose)