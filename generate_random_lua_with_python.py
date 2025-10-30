import random
import string
import os

def generate_random_filename(length=10, extension=".lua"):
    """Generate a random filename with specified length and extension"""
    letters = string.ascii_letters + string.digits
    return ''.join(random.choice(letters) for _ in range(length)) + extension

# Create a table to store student grades (represented as a Python dictionary)
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88},
    {"name": "Frank", "grade": 81},
    {"name": "Grace", "grade": 94}
]

# Function to calculate average grade
def calculate_average(grades):
    if not grades:
        return 0
    total = sum(student["grade"] for student in grades)
    return total / len(grades)

# Calculate average
average = calculate_average(student_grades)

# Generate random filename
random_filename = generate_random_filename()

# Create the Lua file content
lua_content = f"""-- Student Grades Data
local studentData = {{
  average = {average:.2f},
  students = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n'

lua_content += """  }
}

return studentData
"""

# Write the content to the random-named file
with open(random_filename, 'w') as file:
    file.write(lua_content)

print(f"Successfully created file: {random_filename}")
print(f"Average grade: {average:.2f}")
print("\nStudent Grades:")
for student in student_grades:
    print(f"  {student['name']}: {student['grade']}")