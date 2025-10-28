import random
import string
import os

def generate_random_filename(extension=".lua"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def create_lua_file_with_grades():
    # 学生成绩数据
    students = [
        {"name": "张三", "score": 85},
        {"name": "李四", "score": 92},
        {"name": "王五", "score": 78},
        {"name": "赵六", "score": 88},
        {"name": "钱七", "score": 95}
    ]
    
    # 计算平均分
    total = sum(student["score"] for student in students)
    average = total / len(students) if students else 0
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    # 创建Lua文件并写入数据
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write("-- 学生成绩表 (随机生成文件)\n")
        f.write("local student_grades = {\n")
        for student in students:
            f.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
        f.write("}\n\n")
        
        f.write(f"-- 计算出的平均分\n")
        f.write(f'local average = {average:.2f}\n\n')
        
        f.write("-- 输出结果\n")
        f.write('print("学生成绩列表:")\n')
        f.write('for i, student in ipairs(student_grades) do\n')
        f.write('    print(i .. ". " .. student.name .. ": " .. student.score)\n')
        f.write('end\n\n')
        
        f.write('print("\\n平均分: " .. string.format("%.2f", average))\n\n')
        
        f.write("-- 返回数据\n")
        f.write("return {\n")
        f.write("    students = student_grades,\n")
        f.write("    average = average\n")
        f.write("}\n")
    
    print(f"已创建随机命名的Lua文件: {filepath}")
    print(f"文件内容:")
    with open(filepath, 'r', encoding='utf-8') as f:
        print(f.read())
    
    return filepath

if __name__ == "__main__":
    create_lua_file_with_grades()