-- Student grades and average
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88},
}

local average = 87.80

-- Function to get the average
local function get_average()
    return average
end

return {grades = student_grades, average = get_average()}
