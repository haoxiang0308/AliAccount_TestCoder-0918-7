# Elixir 宏：编译时信息收集器

这个项目包含一个Elixir宏，用于在编译时收集和保存编译信息。

## 功能

- 定义了一个名为 `print_and_save_compile_info/0` 的宏
- 在编译时收集以下信息：
  - 当前模块名称
  - 源文件路径
  - 当前行号
  - 当前函数
  - 节点名称
  - Elixir版本
  - OTP版本
- 将信息打印到控制台
- 将信息保存到随机命名的.ex文件中

## 文件说明

- `compiler_macro.ex` - 包含宏定义和示例模块
- `test_macro.exs` - 测试脚本，演示宏的使用
- `compile_info_*.ex` - 由宏生成的随机命名文件（包含编译时信息）

## 实现细节

宏使用以下技术：
- `__CALLER__` 特殊形式获取编译时上下文信息
- `System.system_time(:second)` 和 `:rand.uniform(10000)` 生成唯一的文件名
- `File.write!/2` 保存信息到文件
- `quote` 和 `unquote` 处理代码生成

## 使用方法

1. 引入模块：`require CompilerInfo`
2. 在代码中调用宏：`CompilerInfo.print_and_save_compile_info()`

每次调用宏时，都会在编译时执行并生成一个新的随机命名文件。

## 示例输出

宏生成的文件包含类似以下内容的信息：
```
# 编译时信息
# 文件: "/workspace/test_macro.exs"
# 模块: TestModule2
# 行号: 10
# 函数: {:another_test, 0}
# 节点: :nonode@nohost
# Elixir版本: "1.14.0"
# OTP版本: "25"
# 编译时间: ~U[2025-10-15 17:34:29.132140Z]

compile_info = %{elixir_version: "1.14.0", file: "/workspace/test_macro.exs", function: {:another_test, 0}, line: 10, module: TestModule2, node: :nonode@nohost, otp_release: "25"}
```