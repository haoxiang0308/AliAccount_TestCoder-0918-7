# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时收集和保存信息到随机命名的.ex文件中。

## 功能

- `print_compile_info/0` 宏：在编译时收集环境信息并保存到随机命名的.ex文件中
- 收集的信息包括：
  - 文件路径
  - 当前模块
  - 当前行号
  - 当前函数
  - 节点信息
  - 上下文信息
  - 别名和依赖
  - 时间戳

## 宏定义

宏定义在 `CompileTimeInfo` 模块中，使用 `quote` 和 `unquote` 来生成代码。宏在编译时执行，因此可以访问编译时环境信息。

## 使用方法

1. 引入 `CompileTimeInfo` 模块：
   ```elixir
   require CompileTimeInfo
   ```

2. 在模块中使用宏：
   ```elixir
   defmodule MyModule do
     require CompileTimeInfo

     # 在模块级别使用宏
     CompileTimeInfo.print_compile_info()

     def my_function do
       # 在函数内部使用宏
       CompileTimeInfo.print_compile_info()
       :ok
     end
   end
   ```

## 实现细节

- 使用 `:crypto.strong_rand_bytes/1` 生成加密安全的随机字节
- 使用 `Base.encode16/1` 将随机字节转换为十六进制字符串作为文件名
- 保存到当前目录，如果失败则尝试保存到 `/tmp` 目录
- 包含错误处理以应对文件写入失败的情况

## 示例

`compile_time_macro.ex` 文件包含完整的实现和使用示例。

## 注意

- 宏在编译时执行，因此信息反映的是编译时的环境
- 生成的随机命名文件包含编译时收集的完整信息
- 如果系统中没有安装Elixir，可以使用在线编译器或本地环境进行测试