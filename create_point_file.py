import struct
import random
import string
import os

# Определяем структуру точки
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

# Создаем точку
point = Point(3.14, 2.71)

# Создаем случайное имя файла
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
file_name = f"point_data_{random_name}.bin"

# Сохраняем данные точки в бинарный файл
with open(file_name, 'wb') as f:
    # Записываем x и y как 64-битные числа с плавающей точкой
    f.write(struct.pack('dd', point.x, point.y))

print(f"Point structure created with x={point.x}, y={point.y}")
print(f"Point data saved to file: {file_name}")

# Создаем файл с описанием структуры на языке Zig
zig_code = '''// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
};

// Функция для создания новой точки
fn createPoint(x: f64, y: f64) Point {
    return Point{ .x = x, .y = y };
}
'''

with open("point_struct.zig", "w") as f:
    f.write(zig_code)

print("Zig structure definition saved to point_struct.zig")