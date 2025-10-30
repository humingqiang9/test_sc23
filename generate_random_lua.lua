-- Script to create a random-named Lua file with student grades and average

-- Function to generate a random string
function randomString(length)
    local result = {}
    for i = 1, length do
        -- Choose a random character from a-zA-Z0-9
        local charType = math.random(3)
        if charType == 1 then -- lowercase
            table.insert(result, string.char(math.random(97, 122)))
        elseif charType == 2 then -- uppercase
            table.insert(result, string.char(math.random(65, 90)))
        else -- number
            table.insert(result, string.char(math.random(48, 57)))
        end
    end
    return table.concat(result)
end

-- Create a table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88},
    {name = "Frank", grade = 81},
    {name = "Grace", grade = 94}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate average
local average = calculateAverage(studentGrades)

-- Generate random filename
math.randomseed(os.time())
local randomFileName = randomString(10) .. ".lua"

-- Open file for writing
local file = io.open(randomFileName, "w")

if file then
    -- Write the Lua table to the file
    file:write("-- Student Grades Data\n")
    file:write("local studentData = {\n")
    file:write("  average = " .. string.format("%.2f", average) .. ",\n")
    file:write("  students = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("  }\n")
    file:write("}\n\n")
    file:write("return studentData\n")
    
    file:close()
    
    print("Successfully created file: " .. randomFileName)
    print("Average grade: " .. string.format("%.2f", average))
else
    print("Error: Could not create file " .. randomFileName)
end