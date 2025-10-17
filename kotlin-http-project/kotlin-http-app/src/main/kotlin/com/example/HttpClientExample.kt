package com.example

import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.plugins.logging.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import io.ktor.http.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.coroutines.*
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import java.io.File
import kotlin.random.Random

@Serializable
data class HttpBinResponse(
    val origin: String,
    val headers: Map<String, String>,
    val args: Map<String, String> = mapOf(),
    val url: String
)

/**
 * Performs an HTTP GET request using Ktor client within a Kotlin coroutine,
 * and saves the response to a randomly named .kt file.
 */
suspend fun performHttpRequestAndSaveToFile() {
    val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json(Json {
                ignoreUnknownKeys = true
            })
        }
        install(Logging) {
            logger = Logger.DEFAULT
            level = LogLevel.INFO
        }
        install(HttpTimeout) {
            requestTimeoutMillis = 30000
            connectTimeoutMillis = 30000
            socketTimeoutMillis = 30000
        }
    }

    try {
        println("Initiating HTTP request...")
        val response: HttpBinResponse = client.get("https://httpbin.org/ip") {
            headers {
                append(HttpHeaders.ContentType, ContentType.Application.Json)
                append(HttpHeaders.UserAgent, "Ktor Client")
            }
        }.body()

        println("HTTP request successful. Response: $response")

        // Generate a random filename
        val randomFileName = "RandomFile_${Random.nextInt(100000, 999999)}.kt"
        val file = File(randomFileName)

        // Save response data to the randomly named file
        file.writeText(
            """|/*
               | * This is a randomly generated Kotlin file.
               | * It contains the result of an HTTP request made using Kotlin coroutines.
               | */
               |
               |// HTTP Request Result
               |val origin = "${response.origin}"
               |val headers = ${response.headers}
               |val url = "${response.url}"
               |
               |fun main() {
               |    println("Origin: $origin")
               |    println("URL: $url")
               |    println("Headers: $headers")
               |}
               |""".trimMargin()
        )

        println("Response saved to file: $randomFileName")
    } catch (e: Exception) {
        println("An error occurred during the HTTP request: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
        println("HTTP client closed.")
    }
}

/**
 * Main function to launch the coroutine and execute the HTTP request.
 */
fun main() = runBlocking {
    performHttpRequestAndSaveToFile()
}