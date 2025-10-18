-- Script to create a random-named Lua file with student grades and average

-- Create a table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 91
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate average grade
local average_grade = calculate_average(student_grades)

-- Generate a random filename
math.randomseed(os.time()) -- Seed the random number generator
local random_name = "grades_" .. math.random(100000, 999999) .. ".lua"

-- Open file for writing
local file = io.open(random_name, "w")

if file then
    -- Write the student grades table to the file
    file:write("-- Student grades and average score\n")
    file:write("local student_data = {\n")
    
    for name, grade in pairs(student_grades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    
    file:write("}\n\n")
    file:write(string.format("local average_score = %.2f\n\n", average_grade))
    
    -- Add a function to get the data
    file:write("function get_student_data()\n")
    file:write("    return {\n")
    file:write("        grades = student_data,\n")
    file:write(string.format("        average = %.2f\n", average_grade))
    file:write("    }\n")
    file:write("end\n\n")
    
    -- Return the data
    file:write("return {\n")
    file:write("    grades = student_data,\n")
    file:write(string.format("    average = %.2f\n", average_grade))
    file:write("}\n")
    
    -- Close the file
    file:close()
    
    print("Student grades and average saved to: " .. random_name)
    print("Average grade: " .. string.format("%.2f", average_grade))
else
    print("Error: Could not create file " .. random_name)
end