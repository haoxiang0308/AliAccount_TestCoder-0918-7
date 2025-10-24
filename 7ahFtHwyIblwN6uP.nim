proc printMultiplicationTable(size: int) =
  ## Процедура для вывода таблицы умножения размером size x size
  for i in 1..size:
    for j in 1..size:
      stdout.write((i * j).align(4))  # Выравнивание для лучшего отображения
    echo ""  # Новая строка после каждой строки таблицы

# Пример использования
printMultiplicationTable(10)