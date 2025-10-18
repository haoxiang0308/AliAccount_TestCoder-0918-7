-- 创建一个存储学生成绩的Lua表
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(studentGrades) do
    total = total + student.grade
end

local average = total / #studentGrades

-- 打印结果
print("学生成绩:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.grade)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 将数据保存到表中
local result = {
    students = studentGrades,
    average = average
}

-- 返回结果
return result