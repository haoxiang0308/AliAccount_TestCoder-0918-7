# Elixir宏：打印编译时信息并保存到随机命名的.ex文件

## 说明

`macro_example.ex` 文件包含了一个名为 `CompileTimeInfo` 的模块，其中定义了一个名为 `print_compile_info` 的宏。这个宏的功能如下：

1. 在编译时获取当前上下文信息（文件名、模块名、函数名、行号等）
2. 将这些信息打印到控制台
3. 将这些信息保存到一个随机命名的 `.ex` 文件中

## 宏实现详情

```elixir
defmodule CompileTimeInfo do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_part = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_part}.ex"

    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: timestamp
    }

    # 打印信息
    IO.puts("编译时信息:")
    IO.inspect(compile_info)

    # 将信息写入随机命名的文件
    File.write(filename, inspect(compile_info))

    IO.puts("编译时信息已保存到文件: #{filename}")

    # 返回一个简单的值
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  import CompileTimeInfo

  def test_function do
    compile_info = print_compile_info()
    {:ok, compile_info}
  end
end
```

## 使用方法

要使用这个宏，您需要：

1. 确保您的系统已安装Elixir
2. 运行 `elixir macro_example.ex` 来执行示例代码

当宏被调用时，它将在编译时执行以下操作：

- 生成一个包含时间戳和随机数的唯一文件名
- 收集编译时上下文信息
- 在控制台打印这些信息
- 将信息保存到随机命名的.ex文件中

## 输出

每次调用宏时，都会生成一个类似 `compile_info_1700000000_1234.ex` 的文件，其中包含编译时收集的信息。

## 注意

此代码需要Elixir运行时环境才能正确执行。如果您的系统没有安装Elixir，可以使用以下命令安装：

- Ubuntu/Debian: `apt-get install elixir`
- macOS: `brew install elixir`
- 或者参考官方安装指南: https://elixir-lang.org/install.html