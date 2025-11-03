# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Function to calculate standard deviation
function calculate_std(arr)
    n = length(arr)
    avg = calculate_mean(arr)
    variance = sum((x - avg)^2 for x in arr) / n
    return sqrt(variance)
end

# Test the functions with sample arrays
println("Basic Array Operations in Julia")
println("="^30)

# Sample arrays for testing
test_array1 = [1, 2, 3, 4, 5]
test_array2 = [10, 20, 30, 40, 50]
test_array3 = [2.5, 3.7, 1.2, 8.9, 4.3]

println("Array 1: ", test_array1)
println("Sum: ", calculate_sum(test_array1))
println("Mean: ", calculate_mean(test_array1))
println("Max: ", find_maximum(test_array1))
println("Min: ", find_minimum(test_array1))
println("Std Dev: ", calculate_std(test_array1))

println("\nArray 2: ", test_array2)
println("Sum: ", calculate_sum(test_array2))
println("Mean: ", calculate_mean(test_array2))
println("Max: ", find_maximum(test_array2))
println("Min: ", find_minimum(test_array2))
println("Std Dev: ", calculate_std(test_array2))

println("\nArray 3: ", test_array3)
println("Sum: ", calculate_sum(test_array3))
println("Mean: ", calculate_mean(test_array3))
println("Max: ", find_maximum(test_array3))
println("Min: ", find_minimum(test_array3))
println("Std Dev: ", calculate_std(test_array3))

# Demonstrate operations with random array
println("\nRandom Array Operations:")
random_array = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("Random Array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))
println("Max: ", find_maximum(random_array))
println("Min: ", find_minimum(random_array))
println("Std Dev: ", calculate_std(random_array))