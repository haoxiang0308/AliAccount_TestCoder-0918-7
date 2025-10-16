import kotlinx.coroutines.*

/**
 * Example of using Kotlin coroutines for network requests.
 * This script demonstrates how to make concurrent network requests using coroutines.
 */
suspend fun main() {
    println("Starting network requests with Kotlin Coroutines...")
    
    // Using the main coroutine scope
    coroutineScope {
        // Launch multiple concurrent requests
        val request1 = async { makeNetworkRequest("https://httpbin.org/delay/1") }
        val request2 = async { makeNetworkRequest("https://httpbin.org/delay/2") }
        val request3 = async { makeNetworkRequest("https://httpbin.org/json") }
        
        // Wait for all requests to complete
        val result1 = request1.await()
        val result2 = request2.await()
        val result3 = request3.await()
        
        println("\nAll requests completed!")
        println("Request 1 status: ${result1.first}")
        println("Request 2 status: ${result2.first}")
        println("Request 3 status: ${result3.first}")
    }
    
    println("\nCoroutine network requests completed successfully!")
}

/**
 * Simulates a network request (since we can't make actual network calls in this environment)
 * In a real application, this would make actual HTTP requests.
 */
suspend fun makeNetworkRequest(url: String): Pair<Int, String> {
    return withContext(Dispatchers.IO) {
        println("Making request to: $url")
        
        // Simulate network delay
        delay(1000)
        
        // In a real implementation, you would use an HTTP client like Ktor or OkHttp
        // For this example, we'll simulate a successful response
        Pair(200, "Response from $url")
    }
}