-- 生成随机文件名的函数
local function generateRandomName()
    local randomName = ""
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    math.randomseed(os.time())
    
    for i = 1, 12 do  -- 减少字符数以生成更短的名称
        randomName = randomName .. chars:sub(math.random(1, #chars), math.random(1, #chars))
    end
    
    return randomName
end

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

-- 生成随机文件名并保存结果
local randomFileName = generateRandomName() .. ".lua"
local file = io.open(randomFileName, "w")

if file then
    file:write("-- 学生成绩和平均分数据\n")
    file:write("local data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("        {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("    },\n")
    file:write("    average = " .. string.format("%.2f", average) .. "\n")
    file:write("}\n\n")
    file:write("return data\n")
    
    file:close()
    print("\n数据已保存到文件: " .. randomFileName)
else
    print("无法创建文件: " .. randomFileName)
end