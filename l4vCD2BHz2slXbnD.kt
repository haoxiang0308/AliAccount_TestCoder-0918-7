import kotlinx.coroutines.*

// 使用协程发起网络请求
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 实际的网络请求逻辑会在这里
        delay(1000) // 模拟网络延迟
        """{
  "args": {
    "test": "123"
  }, 
  "headers": {
    "Accept": "*/*", 
    "Host": "httpbin.org", 
    "User-Agent": "curl/7.88.1", 
    "X-Amzn-Trace-Id": "Root=1-6902fa7b-31a32f3f3f78cfbe78e89435"
  }, 
  "origin": "47.236.124.218", 
  "url": "https://httpbin.org/get?test=123"
}"""
    }
}

fun main() = runBlocking {
    val result = performNetworkRequest()
    println("网络请求结果: $result")
}
