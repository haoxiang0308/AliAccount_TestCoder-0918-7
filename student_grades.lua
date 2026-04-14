-- 创建学生成绩表
local students = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local function calculate_average(students)
    local total = 0
    local count = #students
    
    for _, student in ipairs(students) do
        total = total + student.score
    end
    
    return count > 0 and total / count or 0
end

-- 生成随机文件名
math.randomseed(os.time())
local random_suffix = math.random(1000, 9999)
local filename = "grades_" .. random_suffix .. ".lua"

-- 计算平均分
local average = calculate_average(students)

-- 准备输出内容
local output = [[
-- 学生成绩数据
local students = {
]]

for _, student in ipairs(students) do
    output = output .. string.format('    {name = "%s", score = %d},\n', student.name, student.score)
end

output = output .. string.format([[
}

-- 平均分: %.2f
local average_score = %.2f

return {students = students, average = average_score}
]], average, average)

-- 写入文件
local file = io.open(filename, "w")
if file then
    file:write(output)
    file:close()
    print("文件已保存: " .. filename)
    print("平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. filename)
end
