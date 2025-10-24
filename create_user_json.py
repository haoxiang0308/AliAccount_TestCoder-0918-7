import json
import random
import string

# Определяем структуру User с полями имя и возраст
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def main():
    # Создаем экземпляр структуры User
    user = User("Иван", 30)
    
    # Генерируем случайное имя файла
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"{random_filename}.json"
    
    # Сохраняем структуру в файл в формате JSON
    user_dict = {"name": user.name, "age": user.age}
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_dict, file, ensure_ascii=False, indent=2)
    
    print(f"Структура пользователя сохранена в файл: {filename}")

if __name__ == "__main__":
    main()