fun filterStrings(stringList: List<String>, filterPattern: String): List<String> {
    return stringList.filter { it.contains(filterPattern, ignoreCase = true) }
}

fun main() {
    val strings = listOf("Hello", "World", "Kotlin", "Programming", "Code")
    val filtered = filterStrings(strings, "o")
    println(filtered) // Выведет: [World, Kotlin, Code]
}