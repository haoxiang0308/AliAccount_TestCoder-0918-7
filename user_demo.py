import random
import string
from datetime import datetime

# Определяем класс User (эквивалент Rust-структуры)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр класса User
user = User("John Doe", 30)

# Генерируем случайное имя файла
# Используем текущее время и случайную строку для уникальности
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
random_filename = f"user_data_{timestamp}_{random_string}.txt"

# Записываем данные пользователя в файл
with open(random_filename, 'w') as file:
    file.write(f"Name: {user.name}\n")
    file.write(f"Age: {user.age}\n")

print(f"Данные пользователя сохранены в файл: {random_filename}")