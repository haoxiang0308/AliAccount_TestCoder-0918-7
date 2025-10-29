defmodule CompileInfoMacro do
  @moduledoc """
  A module that provides a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info do
    # 获取当前时间戳作为部分文件名
    timestamp = System.system_time(:second)
    # 生成随机数作为文件名的一部分
    random_part = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_part}.ex"

    # 获取当前模块和函数信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line

    # 编译时信息
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # 将信息打印到控制台
    IO.puts("Compile-time information:")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的文件
    File.write(filename, inspect(compile_info))

    # 返回信息
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end