# Julia script for basic array operations

# Define a function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Define a function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Define a function to demonstrate various array operations
function array_operations_demo()
    # Create a sample array
    sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    println("Original array: ", sample_array)
    
    # Calculate sum
    total = calculate_sum(sample_array)
    println("Sum of array elements: ", total)
    
    # Calculate mean
    avg = calculate_mean(sample_array)
    println("Mean of array elements: ", avg)
    
    # Additional operations
    println("Maximum value: ", maximum(sample_array))
    println("Minimum value: ", minimum(sample_array))
    println("Length of array: ", length(sample_array))
    
    # Create another array with random values
    random_array = rand(1:100, 10)
    println("\nRandom array: ", random_array)
    println("Sum of random array: ", calculate_sum(random_array))
    println("Mean of random array: ", calculate_mean(random_array))
end

# Import Statistics package for mean function
using Statistics

# Run the demo
array_operations_demo()