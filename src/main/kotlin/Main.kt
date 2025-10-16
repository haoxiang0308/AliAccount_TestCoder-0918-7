import kotlinx.coroutines.*
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

// 实际发起HTTP请求的函数
suspend fun fetchFromNetwork(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/get") // 一个测试API
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "Kotlin App")
        
        val responseCode = connection.responseCode
        if (responseCode == HttpURLConnection.HTTP_OK) {
            val response = connection.inputStream.bufferedReader().readText()
            connection.disconnect()
            response
        } else {
            "Error: HTTP $responseCode"
        }
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String): String {
    val randomName = "NetworkResult_${UUID.randomUUID().toString().substring(0, 8)}.kt"
    val file = File(randomName)
    file.writeText(content)
    println("内容已保存到文件: $randomName")
    return randomName
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 使用协程发起网络请求
    val result = fetchFromNetwork()
    
    println("收到响应 (前200个字符): ${result.take(200)}...")
    
    // 生成要保存的内容
    val fileContent = """
        // 由网络请求结果生成的文件
        const val NETWORK_RESPONSE = ${result.replace("\"", "\"\"").replace("\n", "\\n")}
        
        fun getNetworkResult(): String {
            return NETWORK_RESPONSE
        }
        
        fun printNetworkResult() {
            println("网络请求结果:")
            println(NETWORK_RESPONSE)
        }
        
        fun main() {
            printNetworkResult()
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val fileName = saveToRandomKtFile(fileContent)
    println("完成！结果已保存到 $fileName")
}