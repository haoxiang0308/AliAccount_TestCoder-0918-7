# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(A)

println()

println("Transposed Matrix:")
B = transpose(A)
display(B)

# Alternative way to transpose using the ' operator
println()
println("Transposed Matrix using \\\' operator:")
C = A'
display(C)