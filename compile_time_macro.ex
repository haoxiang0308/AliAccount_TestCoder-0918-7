defmodule CompileTimeMacro do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    function = __CALLER__.function

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "/workspace/#{random_name}.ex"

    # 编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      function: function,
      compile_time: DateTime.utc_now(),
      random_filename: filename
    }

    # 打印信息到控制台
    IO.puts("Compile-time information:")
    IO.puts("Module: #{inspect(info.module)}")
    IO.puts("File: #{info.file}")
    IO.puts("Line: #{info.line}")
    IO.puts("Function: #{inspect(info.function)}")
    IO.puts("Compile time: #{info.compile_time}")
    IO.puts("Info saved to: #{info.random_filename}")

    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # Compile-time Information
    # Generated at: #{info.compile_time}

    %{
      module: #{inspect(info.module)},
      file: #{inspect(info.file)},
      line: #{info.line},
      function: #{inspect(info.function)},
      compile_time: #{inspect(info.compile_time)},
      random_filename: #{inspect(info.random_filename)}
    }
    """)

    # 返回一个简单的值，因为宏必须返回有效的Elixir表达式
    quote do
      unquote("Compile info saved to #{info.random_filename}")
    end
  end
end