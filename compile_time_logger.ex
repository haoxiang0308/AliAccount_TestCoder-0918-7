defmodule CompileTimeLogger do
  @moduledoc """
  一个在编译时记录信息的模块。
  
  使用 `log_compile_time/1` 宏可以在编译时打印信息并保存到随机命名的 .ex 文件中。
  """

  @doc """
  在编译时记录信息到随机命名的 .ex 文件

  ## 示例

      defmodule Example do
        import CompileTimeLogger
        
        log_compile_time("这是编译时信息")
        
        # 也可以传入变量
        some_value = 42
        log_compile_time("变量值: #{some_value}")
      end
  """
  defmacro log_compile_time(message) do
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    random_suffix = Enum.join(Enum.take_random('abcdefghijklmnopqrstuvwxyz0123456789', 8), "")
    filename = "compile_log_#{timestamp}_#{random_suffix}.ex"
    
    quote do
      IO.puts("[编译时] #{unquote(message)}")
      
      # 生成文件内容
      file_content = """
      # 编译时日志 - #{unquote(timestamp)}
      # 消息: #{unquote(message)}
      
      # 此文件由 CompileTimeLogger 在编译时自动生成
      
      """ 
      
      # 写入文件
      File.write!(filename, file_content)
      
      # 返回 nil 以不影响代码执行
      nil
    end
  end
end