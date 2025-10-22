-- Lua script to store student grades in a table and calculate average score
-- Store student grades in a table
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Calculate average score
local total = 0
local count = 0

for i, student in ipairs(student_grades) do
    total = total + student.grade
    count = count + 1
end

local average = total / count

-- Print the student grades and average
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print("Name: " .. student.name .. ", Grade: " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Function to save the table to a file
local function save_to_file(data, filename)
    local file = io.open(filename, "w")
    if file then
        file:write("-- Student grades data\n")
        file:write("return {\n")
        for i, student in ipairs(data) do
            file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
        end
        file:write("    average = " .. string.format("%.2f", average) .. "\n")
        file:write("}\n")
        file:close()
        print("\nData saved to " .. filename)
    else
        print("Error: Could not open file " .. filename .. " for writing")
    end
end

-- Generate a random filename
local random_name = "student_data_" .. math.random(10000, 99999) .. ".lua"

-- Save the data to the randomly named file
save_to_file(student_grades, random_name)