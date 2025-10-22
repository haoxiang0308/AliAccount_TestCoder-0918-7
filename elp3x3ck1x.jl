# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println("Standard Deviation: ", std(arr))
    println()
end

# Import Statistics package for mean and std functions
using Statistics

# Example arrays for demonstration
arr1 = [1, 2, 3, 4, 5]
arr2 = [10, 20, 30, 40, 50]
arr3 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("Basic Array Operations in Julia")
println("="^30)

# Perform operations on example arrays
basic_stats(arr1)
basic_stats(arr2)
basic_stats(arr3)

# Additional operations
println("Additional Operations:")
println("Element-wise addition (arr1 + arr2): ", arr1 + arr2)
println("Element-wise multiplication (arr1 .* arr2): ", arr1 .* arr2)
println("Square root of each element in arr3: ", sqrt.(arr3))