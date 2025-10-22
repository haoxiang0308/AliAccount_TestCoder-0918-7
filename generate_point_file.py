import random
import string
import json

# Определяем структуру точки
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def to_dict(self):
        return {"x": self.x, "y": self.y}

    def __str__(self):
        return f"Point(x={self.x}, y={self.y})"

# Создаем экземпляр точки
point = Point(3.5, 4.2)

# Генерируем случайное имя файла
random_filename = "point_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".txt"

# Сохраняем информацию о точке в файл
with open(random_filename, 'w') as f:
    f.write(f"x: {point.x}, y: {point.y}\n")

print(f"Created Zig-like structure for point: {point}")
print(f"Saved point data to file: {random_filename}")
print(f"File content: x: {point.x}, y: {point.y}")