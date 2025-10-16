// A basic script to make a network request
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI
import java.time.Duration

fun main() {
    println("Making a network request...")
    
    // Create HTTP client
    val client = HttpClient.newHttpClient()
    
    // Create HTTP request
    val request = HttpRequest.newBuilder()
        .uri(URI("https://httpbin.org/get"))
        .timeout(Duration.ofSeconds(10))
        .header("Accept", "application/json")
        .GET()
        .build()
    
    try {
        // Make the network request
        println("Initiating network request...")
        val response = client.send(request, HttpResponse.BodyHandlers.ofString())
        println("Response received with status: ${response.statusCode()}")
        
        println("Response body:")
        println(response.body())
        
        println("\nNetwork request completed!")
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
    }
}