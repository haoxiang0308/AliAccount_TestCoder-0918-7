# Elixir 宏：编译时信息打印和保存

## 概述

此项目实现了一个Elixir宏，能够在编译时打印信息并将信息保存到随机命名的.ex文件中。

## 实现细节

### 宏定义：`print_and_save_compile_info/1`

- 位于 `CompileInfoMacro` 模块中
- 在编译时接收一个参数（通常是一个映射或结构体）
- 生成包含时间戳和随机数的唯一文件名
- 将编译时信息保存到随机命名的.ex文件中
- 在控制台打印编译时信息

### 文件生成

- 文件名格式：`compile_info_{timestamp}_{random_suffix}.ex`
- 文件包含以下信息：
  - 编译时间戳
  - 原始编译时数据
  - 模块信息（文件路径、行号、函数名）
  - 从生成文件中读取信息的示例代码

### 使用方法

```elixir
defmodule ExampleModule do
  require CompileInfoMacro
  
  def test_function do
    CompileInfoMacro.print_and_save_compile_info(%{
      module: __MODULE__,
      function: "test_function",
      data: "This is compile-time data",
      timestamp: DateTime.utc_now(),
      random_number: Enum.random(1..100)
    })
  end
end
```

## 验证结果

- 宏在编译时成功执行
- 多个随机命名的.ex文件已生成
- 每个文件包含唯一的编译时信息
- 运行时函数正常返回预期结果