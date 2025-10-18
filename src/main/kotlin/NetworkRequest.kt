import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.coroutines.*
import kotlinx.serialization.json.Json
import java.io.File
import java.util.*

// 使用Ktor客户端发起网络请求
class NetworkRequestHandler {
    private val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json(Json {
                ignoreUnknownKeys = true
            })
        }
    }
    
    suspend fun makeRequest(url: String): String {
        return try {
            val response: String = client.get(url).body()
            response
        } catch (e: Exception) {
            "请求失败: ${e.message}"
        }
    }
    
    fun close() {
        client.close()
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val fileName = StringBuilder("network_result_")
    repeat(8) {
        fileName.append(('a'..'z').random())
    }
    fileName.append("_${System.currentTimeMillis()}")
    return fileName.toString() + "." + extension
}

// 保存内容到随机命名的文件
fun saveToFile(content: String, extension: String = "kt"): String {
    val fileName = generateRandomFileName(extension)
    val file = File(fileName)
    file.writeText(content)
    return fileName
}

// 主函数
suspend fun main() {
    println("开始网络请求...")
    
    val handler = NetworkRequestHandler()
    
    try {
        // 发起一个示例网络请求（获取JSONPlaceholder的API数据）
        val result = handler.makeRequest("https://jsonplaceholder.typicode.com/posts/1")
        println("网络请求完成")
        
        // 创建包含网络请求结果的Kotlin代码
        val ktContent = """
            // 网络请求结果保存文件
            // 生成时间: ${java.util.Date()}
            // 请求URL: https://jsonplaceholder.typicode.com/posts/1
            
            fun getNetworkResult(): String {
                return ${result.replace("\n", "\\n").replace("\"", "\\\"")}
            }
            
            fun main() {
                println("网络请求结果:")
                println(getNetworkResult())
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        val fileName = saveToFile(ktContent)
        println("结果已保存到文件: $fileName")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    } finally {
        handler.close()
    }
}