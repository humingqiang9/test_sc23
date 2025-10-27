import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name using letters, numbers, and timestamp
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"ExcelFormatter_{random_part}_{timestamp}.vba"
    return filename

def copy_vba_content(source_file, dest_file):
    """Copy content from source to destination file"""
    with open(source_file, 'r') as src:
        content = src.read()
    
    with open(dest_file, 'w') as dest:
        dest.write(content)

def main():
    # Source file with our VBA macro
    source_file = "format_excel_sheet.vba"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Create the destination file path
    dest_path = os.path.join("/workspace", random_filename)
    
    # Copy content to the randomly named file
    copy_vba_content(source_file, dest_path)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    print(f"File location: {dest_path}")
    
    return dest_path

if __name__ == "__main__":
    main()