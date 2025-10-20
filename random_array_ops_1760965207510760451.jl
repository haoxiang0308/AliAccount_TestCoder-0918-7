# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate other basic statistics
function array_statistics(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println()
end

# Example arrays
array1 = [1, 2, 3, 4, 5]
array2 = [10, 20, 30, 40, 50]
array3 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("Basic Array Operations in Julia")
println("===============================")

# Perform operations on example arrays
array_statistics(array1)
array_statistics(array2)
array_statistics(array3)

# Demonstrate with a randomly generated array
random_array = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("Random Array Operations:")
array_statistics(random_array)