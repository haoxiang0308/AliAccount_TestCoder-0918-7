import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应数据
        "{\n  \"userId\": 1,\n  \"id\": 1,\n  \"title\": \"delectus aut autem\",\n  \"completed\": false\n}"
    }
}

fun main() = runBlocking {
    // 发起网络请求
    val response = fetchDataFromNetwork()
    
    // 生成随机文件名
    val randomFileName = "Response_${System.currentTimeMillis()}_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    // 将响应数据保存到随机命名的.kt文件中
    file.writeText("// 网络请求响应数据\nval responseData = \"\"\"$response\"\"\"")
    
    println("网络请求完成，响应已保存到文件: $randomFileName")
    println("响应内容:\n$response")
}