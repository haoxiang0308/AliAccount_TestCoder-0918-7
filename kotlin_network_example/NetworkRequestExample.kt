import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val name = StringBuilder()
    for (i in 0 until 10) {
        name.append(chars[random.nextInt(chars.length)])
    }
    return "${'$'}name.kt"
}

suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            val url = URL("https://httpbin.org/get")  // 示例API
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.connectTimeout = 5000
            connection.readTimeout = 5000
            
            val responseCode = connection.responseCode
            println("Response Code: ${'$'}responseCode")
            
            val response = StringBuilder()
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            reader.use { it ->
                var line: String?
                while (it.readLine().also { line = it } != null) {
                    response.append(line).append("\n")
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${'$'}{e.message}"
        }
    }
}

fun saveToFile(content: String, fileName: String) {
    val file = java.io.File("/workspace/kotlin_network_example/${'$'}fileName")
    file.writeText(content)
    println("Content saved to: ${'$'}{file.absolutePath}")
}

fun main() = runBlocking {
    println("Making network request using Kotlin coroutines...")
    
    // 发起网络请求
    val response = makeNetworkRequest()
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("Generated random file name: ${'$'}randomFileName")
    
    // 保存响应到随机命名的.kt文件
    saveToFile(response, randomFileName)
    
    println("Network request completed and saved to ${'$'}randomFileName")
}