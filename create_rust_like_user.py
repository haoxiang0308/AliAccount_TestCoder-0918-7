import json
import random
import string
import os

# Определяем структуру данных пользователя (аналог Rust структуры)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User (аналогично Rust)
user = User("John", 25)

# Преобразуем в словарь для сериализации
user_dict = {
    "name": user.name,
    "age": user.age
}

# Генерируем случайное имя файла (аналогично Rust функции)
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".json"

# Сохраняем в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump(user_dict, f, ensure_ascii=False, indent=2)

print(f"User data saved to file: {random_filename}")

# Показываем содержимое файла
with open(random_filename, 'r', encoding='utf-8') as f:
    content = f.read()
    print("File content:")
    print(content)