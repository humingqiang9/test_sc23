# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate sum
array_sum = calculate_sum(sample_array)
println("Sum of array elements: ", array_sum)

# Calculate mean
array_mean = calculate_mean(sample_array)
println("Mean of array elements: ", array_mean)

# Additional examples with different arrays
println("\nAdditional Examples:")
arrays = [
    [10, 20, 30],
    [1.5, 2.5, 3.5, 4.5],
    [100, -50, 25, -75]
]

for (i, arr) in enumerate(arrays)
    println("Array $(i): ", arr)
    println("  Sum: ", calculate_sum(arr))
    println("  Mean: ", calculate_mean(arr))
end