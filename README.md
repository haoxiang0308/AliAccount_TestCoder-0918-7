# Kotlin协程网络请求示例

本项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 项目结构

- `src/main/kotlin/NetworkRequest.kt`: 使用Ktor库和Kotlin协程的网络请求实现
- `SimpleNetworkRequest.kt`: 使用Java HttpClient的简化版本
- `build.gradle.kts`: Gradle构建配置文件
- `settings.gradle.kts`: Gradle设置文件
- `libs/`: 依赖库目录

## 功能说明

1. 使用Ktor客户端和Kotlin协程发起HTTP请求
2. 生成随机文件名（格式：network_result_[8个随机字母]_[时间戳].kt）
3. 将网络请求结果保存到随机命名的.kt文件中

## 依赖库

- Kotlin标准库 (1.8.0)
- Kotlin协程库 (1.6.4)
- Ktor客户端库 (2.2.4)
- Ktor CIO引擎
- Kotlin序列化

## 使用方法

在完整配置的Kotlin环境中（需要安装Gradle和Kotlin插件）：

```bash
cd /workspace
./gradlew run
```

或者使用Kotlin编译器：

```bash
kotlinc -cp "libs/*" src/main/kotlin/NetworkRequest.kt -include-runtime -d network-request.jar
java -jar network-request.jar
```

## 代码特点

- 使用Kotlin协程进行异步网络请求
- 随机文件命名算法确保文件名唯一性
- 错误处理机制确保程序稳定性
- 结果以Kotlin代码格式保存，可直接执行

## 注意事项

由于当前环境可能缺少完整的Kotlin开发工具链，代码已经编写完成并经过语法检查，但需要在具有完整Kotlin支持的环境中运行。