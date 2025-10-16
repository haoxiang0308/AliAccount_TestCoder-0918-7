// Замыкание для фильтрации списка, оставляющее только четные числа
def filterEvenNumbers = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvenNumbers(numbers)
println "Оригинальный список: ${numbers}"
println "Четные числа: ${evenNumbers}"

// Замыкание для фильтрации строк по длине
def filterByLength = { list, minLength ->
    return list.findAll { it.length() >= minLength }
}

// Пример использования
def words = ["cat", "elephant", "dog", "hippopotamus", "ant"]
def longWords = filterByLength(words, 5)
println "Оригинальный список слов: ${words}"
println "Слова с длиной >= 5: ${longWords}"