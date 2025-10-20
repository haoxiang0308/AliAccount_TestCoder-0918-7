import uuid

def hello_world():
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = f'hello_{uuid.uuid4().hex}.py'

# Сохранение функции в файл с случайным именем
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as file:
    file.write('def hello_world():\n    print(\'Привет, мир!\')\n\nhello_world()\n')

# Вывод случайного имени файла
print(f'Файл сохранен как: {random_filename}')