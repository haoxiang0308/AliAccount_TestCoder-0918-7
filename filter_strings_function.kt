/**
 * Filters a list of strings based on a predicate function
 * @param strings The input list of strings to filter
 * @param predicate A function that determines if a string should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val originalList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val filteredList = filterStrings(originalList) { it.length > 5 }
    println("Original: $originalList")
    println("Filtered (length > 5): $filteredList")
    
    // Filter strings that start with 'a' or 'b'
    val filteredList2 = filterStrings(originalList) { it.startsWith('a') || it.startsWith('b') }
    println("Filtered (starts with 'a' or 'b'): $filteredList2")
}