# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印和保存编译信息到随机命名的.ex文件中。

## 功能

- 在编译时获取模块信息、文件路径、行号、时间戳等信息
- 将这些信息打印到控制台
- 将信息保存到一个随机命名的.ex文件中（格式：compile_info_[随机字符串].ex）

## 使用方法

在你的模块中使用这个宏：

```elixir
defmodule YourModule do
  require CompileInfoMacro
  
  CompileInfoMacro.print_compile_info(YourModule)
  
  # 你的其他代码...
end
```

## 保存的信息包括

- 模块名称
- 文件路径
- 行号
- 时间戳
- 节点名称
- Elixir版本
- OTP版本

每次运行代码时，都会生成一个新的随机命名的.ex文件，其中包含编译时捕获的信息。