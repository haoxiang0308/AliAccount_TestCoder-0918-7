// Замыкание для фильтрации списка (оставляем только четные числа)
def filterEven = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEven(numbers)
println "Оригинальный список: $numbers"
println "Четные числа: $evenNumbers"