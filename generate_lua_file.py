import random
import string
import os

def generate_random_filename(ext=".lua"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + ext

# 学生成绩数据
student_grades = {
    "张三": 85,
    "李四": 92,
    "王五": 78,
    "赵六": 88,
    "孙七": 95
}

# 计算平均分
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    return sum(grades.values()) / len(grades)

# 生成Lua文件内容
lua_content = '''-- Lua表存储学生成绩并计算平均分
local student_grades = {
'''

# 添加学生和成绩到Lua表
for name, grade in student_grades.items():
    lua_content += f'    ["{name}"] = {grade},\n'

lua_content += '''}

-- 计算平均分的函数
function calculate_average(grades)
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

-- 输出所有学生成绩
print("学生成绩列表:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

-- 计算并输出平均分
local average = calculate_average(student_grades)
print("\\n平均分: " .. string.format("%.2f", average))

-- 返回成绩表和平均分
return {
    grades = student_grades,
    average = average
}
'''

# 生成随机文件名
random_filename = generate_random_filename()

# 写入文件
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"已生成随机命名的Lua文件: {random_filename}")
print("文件内容:")
print(lua_content)