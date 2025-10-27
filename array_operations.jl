# Julia script for basic array operations
# This script demonstrates sum and mean calculations on arrays

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array with random values
using Random
random_arr = rand(1:100, 10)
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Function to calculate sum
function calculate_sum(input_array)
    return sum(input_array)
end

# Function to calculate mean
function calculate_mean(input_array)
    return mean(input_array)
end

# Using the functions
println("\nUsing custom functions:")
println("Sum using function: ", calculate_sum(arr))
println("Mean using function: ", calculate_mean(arr))