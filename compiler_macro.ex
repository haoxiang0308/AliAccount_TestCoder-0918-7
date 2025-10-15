defmodule CompilerInfo do
  defmacro print_and_save_compile_info do
    # 获取当前时间戳用于生成唯一文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      node: Node.self(),
      elixir_version: System.version(),
      otp_release: System.otp_release()
    }
    
    # 打印信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.inspect(compile_info, label: "编译信息")
    
    # 保存信息到随机命名的文件
    file_content = 
      """
      # 编译时信息
      # 文件: #{inspect(compile_info.file)}
      # 模块: #{inspect(compile_info.module)}
      # 行号: #{inspect(compile_info.line)}
      # 函数: #{inspect(compile_info.function)}
      # 节点: #{inspect(compile_info.node)}
      # Elixir版本: #{inspect(compile_info.elixir_version)}
      # OTP版本: #{inspect(compile_info.otp_release)}
      # 编译时间: #{inspect(DateTime.utc_now())}
      
      compile_info = #{inspect(compile_info)}
      """
    
    File.write!(filename, file_content)
    IO.puts("编译信息已保存到文件: #{filename}")
    
    # 返回一个简单的值，这样宏可以在代码中使用
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfo
  
  def test_function do
    # 调用宏，这将在编译时执行
    compile_info = CompilerInfo.print_and_save_compile_info()
    IO.puts("在运行时访问编译信息:")
    IO.inspect(compile_info)
    :ok
  end
end