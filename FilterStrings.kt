fun filterStrings(list: List<String>, keyword: String): List<String> {
    return list.filter { it.contains(keyword, ignoreCase = true) }
}

fun main() {
    val strings = listOf("This is a test", "Filter this string", "No keyword here", "Another filter example")
    val keyword = "filter"
    val filtered = filterStrings(strings, keyword)
    println("Filtered strings: $filtered")
}