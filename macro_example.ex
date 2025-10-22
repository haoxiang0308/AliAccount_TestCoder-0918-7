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