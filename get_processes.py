import psutil
import random
import string

# Генерируем случайное имя файла
random_filename = "processes_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".txt"

# Получаем список процессов
processes = psutil.process_iter()

# Сохраняем информацию о процессах в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    for process in processes:
        try:
            # Получаем информацию о процессе
            pid = process.pid
            name = process.name()
            status = process.status()
            f.write(f"PID: {pid}, Name: {name}, Status: {status}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Игнорируем процессы, к которым нет доступа или которые уже завершены
            pass

print(f"Список процессов сохранен в файл: {random_filename}")