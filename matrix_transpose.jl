# 创建一个矩阵并进行转置操作

# 创建一个 3x3 的矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A':")
display(A_transpose)

# 使用 ' 运算符进行转置（对于实数矩阵，这等同于transpose函数）
A_transpose_alt = A'

println("\n使用 ' 运算符转置后的矩阵 A':")
display(A_transpose_alt)

# 创建一个随机矩阵进行演示
B = rand(3, 4)

println("\n随机矩阵 B:")
display(B)

println("\n转置后的随机矩阵 B':")
display(transpose(B))