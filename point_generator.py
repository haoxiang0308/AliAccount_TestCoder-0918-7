import random
import string
from dataclasses import dataclass

# 定义一个表示坐标点的类（类似Scala的样例类）
@dataclass
class Point:
    x: float
    y: float
    
    def __repr__(self):
        return f'Point({self.x}, {self.y})'

def generate_random_filename(extension=".py"):
    """生成随机文件名"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"point_{random_string}{extension}"

def save_point_class_to_random_file():
    # 创建一个坐标点实例
    point = Point(3.5, 4.2)
    
    # 生成随机文件名
    random_filename = generate_random_filename(".scala")
    
    # 将样例类定义写入随机命名的文件
    with open(random_filename, 'w') as file:
        file.write(f'''// 随机生成的坐标点文件
case class Point(x: Double, y: Double) {{
  override def toString: String = s"Point($$x, $$y)"
}}

// 示例坐标点
val examplePoint = Point({point.x}, {point.y})
println(examplePoint)
''')
    
    print(f"坐标点样例类已保存到文件: {random_filename}")
    print(f"坐标点: {point}")
    
    return random_filename

if __name__ == "__main__":
    save_point_class_to_random_file()