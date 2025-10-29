import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a given number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Generate a random filename
def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

# Save the factorial function to a randomly named file
def save_factorial_function_to_random_file():
    """Save the factorial function to a randomly named file."""
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    with open(filepath, 'w') as f:
        f.write('''def factorial(n):
    """
    Calculate the factorial of a given number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result''')
    
    print(f"Factorial function saved to: {filepath}")
    return filepath

# Example usage
if __name__ == "__main__":
    # Test the factorial function
    print(f"Factorial of 5: {factorial(5)}")
    
    # Save to random file
    saved_file = save_factorial_function_to_random_file()