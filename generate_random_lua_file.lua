-- Script to generate a random-named Lua file with student grades and average
math.randomseed(os.time()) -- Seed the random number generator

-- Generate a random filename
local randomName = "student_data_" .. math.random(1000, 9999) .. ".lua"

-- Lua table to store student grades
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

local average = calculateAverage(studentGrades)

-- Write the data to the randomly named file
local file = io.open(randomName, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    for name, grade in pairs(studentGrades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    file:write("}\n\n")
    file:write(string.format("local average = %.2f\n\n", average))
    file:write("-- Function to calculate average grade\n")
    file:write("function calculateAverage(grades)\n")
    file:write("    local sum = 0\n")
    file:write("    local count = 0\n")
    file:write("    \n")
    file:write("    for name, grade in pairs(grades) do\n")
    file:write("        sum = sum + grade\n")
    file:write("        count = count + 1\n")
    file:write("    end\n")
    file:write("    \n")
    file:write("    if count > 0 then\n")
    file:write("        return sum / count\n")
    file:write("    else\n")
    file:write("        return 0\n")
    file:write("    end\n")
    file:write("end\n\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = average,\n")
    file:write("    calculateAverage = calculateAverage\n")
    file:write("}\n")
    
    file:close()
    print("Student grades and average saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end