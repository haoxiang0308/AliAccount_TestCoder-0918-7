defmodule CompileTimeInfo do
  @moduledoc """
  模块用于定义宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    quote do
      # 获取编译时信息
      file = __ENV__.file
      module = __MODULE__
      line = __ENV__.line
      function = __ENV__.function
      node = Node.self()
      context = __ENV__.context
      aliases = __ENV__.aliases
      requires = __ENV__.requires

      # 创建编译时信息映射
      info = %{
        file: file,
        module: module,
        line: line,
        function: function,
        node: node,
        context: context,
        aliases: aliases,
        requires: requires,
        timestamp: DateTime.utc_now() |> DateTime.to_string()
      }

      # 生成随机文件名
      random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
      # 使用当前工作目录而不是系统临时目录，以确保可访问性
      filename = Path.join(".", "#{random_name}.ex")

      # 将信息写入文件
      try do
        File.write!(filename, "# Compile-time information\n" <> inspect(info, pretty: true))
        IO.puts("编译时信息已保存到: #{filename}")
        IO.inspect(info)
      rescue
        e ->
          IO.puts("无法保存信息到文件: #{e.__struct__}: #{e.message}")
          # 如果无法写入当前目录，则尝试写入 /tmp（如果可用）
          fallback_filename = Path.join("/tmp", "#{random_name}.ex")
          try do
            File.write!(fallback_filename, "# Compile-time information\n" <> inspect(info, pretty: true))
            IO.puts("编译时信息已保存到: #{fallback_filename}")
          rescue
            fallback_error ->
              IO.puts("也无法保存到备用位置: #{fallback_error.__struct__}: #{fallback_error.message}")
          end
      end

      # 返回信息
      unquote(Macro.escape(info))
    end
  end

  @doc """
  一个辅助函数，用于在运行时获取并保存信息（如果需要）
  """
  def save_runtime_info do
    info = %{
      module: __MODULE__,
      node: Node.self(),
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      pid: inspect(self())
    }

    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = Path.join(".", "#{random_name}.ex")

    try do
      File.write!(filename, "# Runtime information\n" <> inspect(info, pretty: true))
      IO.puts("运行时信息已保存到: #{filename}")
    rescue
      e ->
        IO.puts("无法保存运行时信息: #{e.__struct__}: #{e.message}")
    end

    info
  end
end

# 使用示例
defmodule TestModule do
  require CompileTimeInfo

  # 在编译时调用宏
  CompileTimeInfo.print_compile_info()

  def test_function do
    # 这也会在编译时调用宏
    CompileTimeInfo.print_compile_info()
    {:ok, "测试完成"}
  end

  def another_function do
    # 另一个使用宏的函数
    info = CompileTimeInfo.print_compile_info()
    {:info, info}
  end
end

# 额外的使用示例
defmodule AnotherTest do
  require CompileTimeInfo

  # 在模块级别使用宏
  CompileTimeInfo.print_compile_info()

  def sample_function do
    # 在函数内部使用宏
    CompileTimeInfo.print_compile_info()
    :completed
  end
end