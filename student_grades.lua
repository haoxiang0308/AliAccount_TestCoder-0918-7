-- Lua script to create a table of student grades, calculate average, and save to a file

-- Create a table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculate_average(grades)
    local total = 0
    for i, student in ipairs(grades) do
        total = total + student.grade
    end
    return total / #grades
end

-- Calculate average
local average = calculate_average(student_grades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Save the table and average to a new file with a random name
math.randomseed(os.time()) -- Initialize random seed
local random_name = "grades_output_" .. math.random(10000, 99999) .. ".lua"

local file = io.open(random_name, "w")
if file then
    file:write("-- Student grades and average\n")
    file:write("local student_grades = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    file:write("local average = " .. string.format("%.2f", average) .. "\n\n")
    file:write("-- Function to get the average\n")
    file:write("local function get_average()\n")
    file:write("    return average\n")
    file:write("end\n\n")
    file:write("return {grades = student_grades, average = get_average()}\n")
    file:close()
    
    print("\nData saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end