fun filterStrings(list: List<String>, filterWord: String): List<String> {
    return list.filter { it.contains(filterWord, ignoreCase = true) }
}

fun main() {
    val strings = listOf("Hello", "World", "Kotlin", "Programming", "hello world")
    val filtered = filterStrings(strings, "hello")
    println("Filtered strings: $filtered")
}