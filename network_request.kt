import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun fetchNetworkData(): String {
    // 使用 delay 模拟网络延迟
    delay(1000)
    return """
        {
            "status": "success",
            "data": {
                "id": 12345,
                "title": "Sample Data from Network Request",
                "description": "This data was fetched using Kotlin coroutines",
                "timestamp": "${System.currentTimeMillis()}"
            }
        }
    """.trimIndent()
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