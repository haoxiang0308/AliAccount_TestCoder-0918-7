# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j)
    if j < 10:
      stdout.write("  ")
    else:
      stdout.write(" ")
  stdout.write("\n")
  
  # Печатаем разделитель
  stdout.write("   ")
  for j in 1..size:
    stdout.write("---")
  stdout.write("\n")
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write(i)
    if i < 10:
      stdout.write(" | ")
    else:
      stdout.write("| ")
    
    for j in 1..size:
      let result = i * j
      stdout.write(result)
      if result < 10:
        stdout.write("  ")
      else:
        stdout.write(" ")
    
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)