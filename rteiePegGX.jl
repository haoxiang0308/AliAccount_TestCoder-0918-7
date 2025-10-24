# Julia script for basic array operations
using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

# Additional operations
max_val = maximum(arr)
min_val = minimum(arr)
println("Maximum value: ", max_val)
println("Minimum value: ", min_val)

# Calculate standard deviation
std_dev = std(arr)
println("Standard deviation: ", std_dev)

# Calculate variance
variance = var(arr)
println("Variance: ", variance)

# Create another array for element-wise operations
arr2 = [2, 4, 6, 8, 10, 12, 14, 16, 18, 20]
println("\nSecond array: ", arr2)

# Element-wise addition
add_result = arr + arr2
println("Element-wise addition: ", add_result)

# Element-wise multiplication
mult_result = arr .* arr2
println("Element-wise multiplication: ", mult_result)

# Square each element
squared = arr .^ 2
println("Squared elements: ", squared)