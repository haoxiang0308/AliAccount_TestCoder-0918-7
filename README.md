# Kotlin协程网络请求示例

本项目展示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 文件说明

1. `NetworkRequestExample.kt` - 基础示例，使用协程模拟网络请求
2. `RealNetworkRequest.kt` - 实际网络请求示例，使用Java HttpClient
3. `SimpleNetworkRequest.kts` - Kotlin脚本版本

## 代码功能

- 使用Kotlin协程发起网络请求
- 将请求结果保存到随机命名的.kt文件中
- 文件名格式：GeneratedFile_[UUID].kt

## 运行说明

要运行这些示例，您需要：

1. 安装Kotlin 1.3+
2. 添加Kotlin协程依赖
3. 编译并运行

### Maven依赖
```xml
<dependency>
    <groupId>org.jetbrains.kotlinx</groupId>
    <artifactId>kotlinx-coroutines-core</artifactId>
    <version>1.6.4</version>
</dependency>
```

### Gradle依赖
```kotlin
implementation 'org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4'
```

## 核心概念

1. **协程**: 使用`kotlinx.coroutines`库实现异步编程
2. **Dispatchers.IO**: 用于执行I/O密集型任务（如网络请求）
3. **runBlocking**: 启动协程的顶级函数
4. **withContext**: 切换协程执行上下文

## 生成的文件

运行代码后，将生成包含网络请求结果的.kt文件，格式如下：

```kotlin
// 生成于 [时间戳]
// 网络请求结果

fun getNetworkResult(): String {
    return "[网络请求结果]"
}

// 示例使用
fun main() {
    println("网络请求结果: ${getNetworkResult()}")
}
```

## 注意事项

- 当前环境的Kotlin版本可能不完全支持协程
- 在实际项目中，请确保正确配置协程依赖
- 网络请求应处理适当的异常情况