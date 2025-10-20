import json
import random
import string

# Определение структуры данных пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("Alice", 30)

# Преобразуем в словарь для сериализации
user_dict = {
    "name": user.name,
    "age": user.age
}

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

# Сохраняем в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump(user_dict, f, ensure_ascii=False, indent=2)

print(f"User data saved to file: {random_filename}")