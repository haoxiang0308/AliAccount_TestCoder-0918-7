import json
import random
import string

# Определяем структуру пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("John Doe", 30)

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".json"

# Сохраняем данные пользователя в файл
with open(random_filename, 'w') as file:
    json.dump({"name": user.name, "age": user.age}, file)

print(f"Данные пользователя сохранены в файл: {random_filename}")