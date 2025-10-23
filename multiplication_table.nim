proc printMultiplicationTable(size: int) =
  ## Выводит таблицу умножения размером size x size
  # Вывод заголовка
  stdout.write("   |")
  for j in 1..size:
    stdout.write(" ", j, " ")
  stdout.write("\n")
  
  # Вывод разделительной линии
  stdout.write("---+")
  for j in 1..size:
    stdout.write("---")
  stdout.write("\n")

  # Вывод строк таблицы
  for i in 1..size:
    stdout.write(i, "  |")
    for j in 1..size:
      stdout.write(" ", i * j, " ")
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)