-- Lua表存储学生成绩并计算平均分

-- 创建一个表来存储学生成绩
local studentGrades = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    Diana = 96,
    Edward = 88,
    Fiona = 91,
    George = 83,
    Helen = 94
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(studentGrades) do
    total = total + grade
    count = count + 1
    print("学生: " .. name .. ", 成绩: " .. grade)
end

local average = total / count
print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

-- 返回结果（如果在模块中使用）
return {
    grades = studentGrades,
    total = total,
    count = count,
    average = average
}