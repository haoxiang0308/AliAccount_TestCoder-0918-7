package network_request

import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 发起网络请求函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 发起一个真实的网络请求，这里使用httpbin.org的API作为示例
            val url = URL("https://httpbin.org/get?kotlin=coroutines")
            val connection = url.openConnection()
            connection.connect()
            
            // 读取响应
            val response = connection.getInputStream().bufferedReader().readText()
            println("网络请求成功，响应长度: ${response.length} 字符")
            response
        } catch (e: Exception) {
            println("网络请求失败: ${e.message}")
            """{"error": "${e.message}"}"""
        }
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    for (i in 0 until 10) {
        sb.append(('a' + random.nextInt(26)).toChar())
    }
    return sb.toString() + ".kt"
}

suspend fun saveNetworkResponseToFile() {
    println("发起网络请求...")
    
    // 获取网络响应
    val response = fetchNetworkData()
    
    // 生成随机文件名
    val fileName = generateRandomFileName()
    val filePath = "/workspace/$fileName"
    
    // 保存响应到文件
    File(filePath).writeText(response)
    
    println("网络响应已保存到文件: $fileName")
    println("完整路径: $filePath")
}

fun main() = runBlocking {
    saveNetworkResponseToFile()
}