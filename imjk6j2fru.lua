-- 学生成绩表 (随机生成文件)
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95},
}

-- 计算出的平均分
local average = 87.60

-- 输出结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print(i .. ". " .. student.name .. ": " .. student.score)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 返回数据
return {
    students = student_grades,
    average = average
}
