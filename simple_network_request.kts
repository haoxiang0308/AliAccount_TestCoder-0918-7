#!/usr/bin/env kotlin

// 导入必要的库
import kotlinx.coroutines.*
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

// 简化的网络请求函数
suspend fun simpleNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/get")
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.setRequestProperty("User-Agent", "Kotlin Coroutines App")
        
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

// 主函数
runBlocking {
    println("开始执行网络请求...")
    
    val result = simpleNetworkRequest()
    
    println("收到响应 (前200个字符): ${result.take(200)}...")
    
    // 创建要保存的内容
    val fileContent = """
        // 由网络请求结果生成的文件
        // 生成时间: ${java.time.LocalDateTime.now()}
        
        const val NETWORK_RESPONSE = \"\"\"${result.replace("\"\"\"", "\\\"\"\"").replace("\n", "\\n")}\"\"\"
        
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
    
    val fileName = saveToRandomKtFile(fileContent)
    println("完成！结果已保存到 $fileName")
}