import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with letters, numbers, and timestamp
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"excel_formatter_{random_part}_{timestamp}.vba"
    return filename

def main():
    # Read the VBA macro content
    with open('format_excel_macro.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the randomly named .vba file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()