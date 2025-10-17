-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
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

-- Calculate the average
local average = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Save to a randomly named file
local randomName = "student_grades_" .. math.random(1000, 9999) .. ".lua"
local file = io.open(randomName, "w")

if file then
    file:write("-- Student grades and average\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- Average grade: " .. string.format("%.2f", average) .. "\n")
    file:write("return studentGrades\n")
    file:close()
    
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end