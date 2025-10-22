-- Lua script to create a table of student grades, calculate average, and save to a random named file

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
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate average
local average_grade = calculate_average(student_grades)

-- Print the table and average to console
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("Name: " .. student.name .. ", Grade: " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average_grade))

-- Generate a random filename
local random_name = "grades_" .. math.random(100000, 999999) .. ".lua"

-- Write the table and average to the random named file
local file = io.open(random_name, "w")
if file then
    file:write("-- Student grades table and average\n")
    file:write("local student_grades = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n")
    file:write("local average_grade = " .. average_grade .. "\n")
    file:write("print(\"Average Grade: \" .. string.format(\"%.2f\", average_grade))\n")
    
    file:close()
    print("\nData saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end