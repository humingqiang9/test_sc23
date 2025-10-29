import sys
import os
sys.path.append('/workspace')

# Import the randomly named file
import SOQGliAwC5 as random_factorial_file

# Test the factorial function
print("Testing the factorial function from the randomly named file:")
test_values = [0, 1, 2, 3, 4, 5, 6]
for val in test_values:
    result = random_factorial_file.factorial(val)
    print(f"factorial({val}) = {result}")