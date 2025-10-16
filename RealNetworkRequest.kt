import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.util.*

// 使用Java HttpClient发起实际网络请求
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/get"))
                .timeout(java.time.Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            "网络请求成功: ${response.statusCode()}\n响应内容: ${response.body().take(200)}..." // 只取前200个字符
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomFileName = "GeneratedFile_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("内容已保存到: $randomFileName")
}

// 主函数
fun main() = runBlocking {
    println("开始网络请求...")
    
    // 发起网络请求
    val result = fetchDataFromNetwork()
    println("收到响应: $result")
    
    // 创建包含响应的代码内容
    val codeContent = """// 生成于 ${Date()}
// 网络请求结果

fun getNetworkResult(): String {
    return "$result"
}

// 示例使用
fun main() {
    println("网络请求结果: \${getNetworkResult()}")
}
"""
    
    // 保存到随机命名的.kt文件
    saveToRandomKtFile(codeContent)
    
    println("完成!")
}