import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun makeNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return "网络请求成功！响应数据：Hello from network!"
}

// 保存内容到随机命名的.kt文件
fun saveToRandomKtFile(content: String): String {
    val randomName = "GeneratedFile_${UUID.randomUUID().toString().substring(0, 8)}.kt"
    val file = File(randomName)
    file.writeText(content)
    println("内容已保存到文件: $randomName")
    return randomName
}

fun main() = runBlocking {
    println("开始执行网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        makeNetworkRequest()
    }
    
    println("收到响应: $result")
    
    // 生成要保存的内容
    val fileContent = """
        // 由网络请求结果生成的文件
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println(getNetworkResult())
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val fileName = saveToRandomKtFile(fileContent)
    println("完成！结果已保存到 $fileName")
}