-- Student grades and average score
local student_data = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 91,
}

local average_score = 88.33

function get_student_data()
    return {
        grades = student_data,
        average = 88.33
    }
end

return {
    grades = student_data,
    average = 88.33
}
