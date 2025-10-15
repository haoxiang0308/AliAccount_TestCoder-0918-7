defmodule CompileTimeInfo do
  @moduledoc """
  模块用于定义宏来打印编译时信息
  """

  defmacro print_compile_info do
    quote do
      # 获取编译时信息
      file = __ENV__.file
      module = __MODULE__
      line = __ENV__.line
      function = __ENV__.function
      node = Node.self()

      # 创建编译时信息字符串
      info = %{
        file: file,
        module: module,
        line: line,
        function: function,
        node: node,
        timestamp: DateTime.utc_now() |> DateTime.to_string()
      }

      # 生成随机文件名
      random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
      filename = Path.join(System.tmp_dir() || "/tmp", "#{random_name}.ex")

      # 将信息写入文件
      File.write!(filename, inspect(info, pretty: true))

      # 打印信息到控制台
      IO.puts("编译时信息已保存到: #{filename}")
      IO.inspect(info)

      # 返回信息
      unquote(Macro.escape(info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileTimeInfo

  def test_function do
    # 在编译时调用宏
    info = CompileTimeInfo.print_compile_info()
    {:ok, info}
  end
end