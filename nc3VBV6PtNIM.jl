# 创建一个矩阵并进行转置操作

# 定义一个3x3矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix' (撇号操作符)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机矩阵示例
random_matrix = rand(3, 4)
println("\n随机矩阵 (3x4):")
display(random_matrix)

println("\n随机矩阵的转置 (4x3):")
display(transpose(random_matrix))