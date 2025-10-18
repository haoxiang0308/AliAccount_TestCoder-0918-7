#!/bin/bash

# 使用curl发起网络请求并保存到随机命名的.kt文件

echo "发起网络请求..."

# 发起网络请求到httpbin.org，获取响应
response=$(curl -s https://httpbin.org/get?test=kotlin_coroutine)

if [ $? -eq 0 ]; then
    echo "网络请求成功"
else
    echo "网络请求失败，使用模拟响应"
    response='{
    "status": "success",
    "data": {
        "message": "Hello from network request!",
        "timestamp": "'$(date +%s)'",
        "random_id": "'$(uuidgen)'"
    }
}'
fi

# 生成随机文件名
random_filename="Generated_$(date +%s)_$(echo $RANDOM | md5sum | head -c 8).kt"

# 创建Kotlin文件内容
cat > "$random_filename" << EOF
// 生成于 $(date)
// 网络请求响应结果

fun getNetworkResponse(): String {
    return """$response"""
}

// 响应数据处理函数
fun processResponse(): Map<String, Any> {
    return mapOf(
        "status" to "success",
        "data" to mapOf(
            "message" to "Hello from network request!",
            "timestamp" to $(date +%s),
            "random_id" to "$(uuidgen)"
        )
    )
}

fun main() {
    println("网络请求响应: \${getNetworkResponse()}")
    println("处理后的数据: \${processResponse()}")
}

// 使用Kotlin协程的示例
import kotlinx.coroutines.*

suspend fun exampleCoroutine() {
    println("协程开始执行")
    delay(1000) // 模拟异步操作
    println("协程执行完成")
}

// 运行协程示例
fun runCoroutineExample() {
    runBlocking {
        exampleCoroutine()
    }
}
EOF

echo "成功创建随机命名的Kotlin文件: $random_filename"
ls -la "$random_filename"