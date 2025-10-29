#!/bin/bash

# Функция для создания резервной копии файла с случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: Файл $source_file не существует."
        exit 1
    fi
    
    # Получаем расширение исходного файла
    local extension="${source_file##*.}"
    if [[ "$extension" == "$source_file" ]]; then
        # Если нет расширения
        extension=""
    else
        # Добавляем точку перед расширением
        extension=".$extension"
    fi
    
    # Генерируем случайное имя файла
    local random_name
    if command -v uuidgen >/dev/null 2>&1; then
        random_name=$(uuidgen)
    else
        random_name=$(date +%s%N)$(shuf -i 1000-9999 -n 1)
    fi
    
    # Формируем имя резервной копии
    local backup_name="${random_name}${extension}"
    
    # Создаем копию файла
    cp "$source_file" "$backup_name"
    
    echo "Резервная копия файла создана: $backup_name"
}

# Проверяем, передан ли аргумент
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <путь_к_файлу_для_резервного_копирования>"
    exit 1
fi

# Вызываем функцию для создания резервной копии
create_backup "$1"