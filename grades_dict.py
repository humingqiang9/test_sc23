import random
import string
import os

def generate_random_filename():
    """Generate a random filename with 10 random characters"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.txt"

def main():
    # Create a dictionary to store grades (equivalent to a Map in Dart)
    grades = {
        'Mathematics': 85.5,
        'Science': 92.0,
        'English': 78.5,
        'History': 88.0,
        'Art': 95.5,
    }

    # Generate a random file name
    random_filename = generate_random_filename()
    
    # Create content to write to the file
    content = "Grades Dictionary:\n"
    for subject, grade in grades.items():
        content += f"{subject}: {grade}\n"

    # Write the content to the file
    file_path = os.path.join('/workspace', random_filename)
    with open(file_path, 'w') as file:
        file.write(content)
    
    print(f'Grades dictionary saved to file: {random_filename}')
    print('Content:')
    print(content)

if __name__ == "__main__":
    main()