#!/bin/bash

# Функция для создания резервной копии файла с случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли исходный файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: файл $source_file не существует"
        exit 1
    fi
    
    # Генерируем случайное имя для резервной копии
    local random_name=$(mktemp --dry-run)
    local backup_name="${random_name##*/}"  # Извлекаем только имя файла без пути
    
    # Создаем резервную копию
    cp "$source_file" "$backup_name"
    
    echo "Резервная копия файла создана: $backup_name"
}

# Проверяем, передан ли аргумент
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

# Вызываем функцию создания резервной копии
create_backup "$1"