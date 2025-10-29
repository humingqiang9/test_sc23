-- Lua script to store student grades in a table and calculate average

-- Create a table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Print all student grades
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

-- Calculate and print the average grade
local average = calculate_average(student_grades)
print("\nAverage Grade: " .. string.format("%.2f", average))

-- Alternative approach using an array of tables
local students = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

print("\nUsing array of tables:")
for i, student in ipairs(students) do
    print(student.name .. ": " .. student.grade)
end

-- Calculate average using the array approach
local sum = 0
for i, student in ipairs(students) do
    sum = sum + student.grade
end
local avg = sum / #students
print("\nAverage Grade (array approach): " .. string.format("%.2f", avg))