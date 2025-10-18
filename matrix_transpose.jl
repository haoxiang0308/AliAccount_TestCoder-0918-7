# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix A:")
display(A)

# Perform transpose operation
A_transpose = transpose(A)
# Alternative: A_transpose = A'

println("\nTransposed matrix A':")
display(A_transpose)

# You can also use the transpose operator directly
B = [1 2; 3 4; 5 6]
println("\nAnother example - original matrix B:")
display(B)

println("\nTransposed matrix B':")
display(transpose(B))