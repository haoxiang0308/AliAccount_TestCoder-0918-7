# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate and display sum
array_sum = calculate_sum(sample_array)
println("Sum of array elements: ", array_sum)

# Calculate and display mean
array_mean = calculate_mean(sample_array)
println("Mean of array elements: ", array_mean)

# Additional examples with different arrays
println("\nMore examples:")
arrays = [
    [10, 20, 30],
    [2.5, 3.7, 1.2, 8.9],
    [100, -50, 25, -75]
]

for (i, arr) in enumerate(arrays)
    println("Array $(i): ", arr)
    println("  Sum: ", calculate_sum(arr))
    println("  Mean: ", calculate_mean(arr))
    println()
end