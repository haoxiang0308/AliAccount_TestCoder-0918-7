fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.isNotEmpty() && it[0].isUpperCase() }
}

fun main() {
    val testList = listOf("hello", "World", "test", "Example", "another", "Test")
    val filtered = filterStrings(testList)
    println("Original: $testList")
    println("Filtered: $filtered")
}