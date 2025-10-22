#!/bin/bash

# 检查是否安装了Kotlin
if ! command -v kotlinc &> /dev/null; then
    echo "Kotlin编译器未找到。请先安装Kotlin。"
    echo "可以通过SDKMAN安装："
    echo "  curl -s https://get.sdkman.io | bash"
    echo "  source \"/root/.sdkman/bin/sdkman-init.sh\""
    echo "  sdk install kotlin"
    exit 1
fi

echo "开始编译Kotlin程序..."

# 设置JVM参数以避免内存问题
export JAVA_OPTS="-Xmx512m"

# 编译Kotlin程序
kotlinc SimpleNetworkRequest.kt -cp libs/kotlinx-coroutines-core-jvm-1.6.4.jar -include-runtime -d NetworkRequestExample.jar

if [ $? -eq 0 ]; then
    echo "编译成功！"
    echo "正在运行程序..."
    
    # 运行程序
    java -jar NetworkRequestExample.jar
    
    echo "程序执行完成。"
    echo "检查生成的随机命名.kt文件："
    ls -la *.kt | grep -v "SimpleNetworkRequest.kt" | grep -v "NetworkRequestExample.kt"
else
    echo "编译失败。"
    echo "可能的原因："
    echo "1. 内存不足 - 尝试增加系统内存"
    echo "2. 依赖库缺失 - 确保kotlinx-coroutines-core-jvm-1.6.4.jar存在"
    echo "3. Kotlin版本不兼容"
fi