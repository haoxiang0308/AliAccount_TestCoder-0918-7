#!/usr/bin/env lua

-- Function to generate a random filename
local function random_filename()
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "student_scores_"
    for i = 1, 8 do
        filename = filename .. chars:sub(math.random(1, #chars), math.random(1, #chars))
    end
    filename = filename .. ".lua"
    return filename
end

-- Create a table to store student scores
local student_scores = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88},
    {name = "Frank", score = 90},
    {name = "Grace", score = 84},
    {name = "Henry", score = 91}
}

-- Calculate the average score
local total = 0
for i, student in ipairs(student_scores) do
    total = total + student.score
end
local average = total / #student_scores

-- Add average to the table
student_scores.average = average

-- Generate random filename
local filename = random_filename()

-- Write the table to the file
local file = io.open(filename, "w")
if file then
    file:write("-- Student Scores Table with Average\n")
    file:write("local student_scores = {\n")
    for i, student in ipairs(student_scores) do
        if student.name then
            file:write(string.format('    {name = "%s", score = %d},\n', student.name, student.score))
        end
    end
    file:write(string.format("    average = %.2f\n", student_scores.average))
    file:write("}\n\nreturn student_scores\n")
    file:close()
    
    print("Student scores table with average has been saved to: " .. filename)
    print("Average score: " .. string.format("%.2f", student_scores.average))
else
    print("Error: Could not create file " .. filename)
end