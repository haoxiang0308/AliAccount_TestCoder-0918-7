defmodule CompilerInfo do
  @moduledoc """
  包含用于在编译时打印和保存信息的宏
  """

  defmacro print_compile_time_info(message) do
    # 获取当前时间戳
    timestamp = DateTime.utc_now()
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = Path.join(File.cwd!(), "#{random_name}.ex")
    
    # 准备要保存的信息
    info = %{
      message: message,
      timestamp: timestamp,
      file: __CALLER__.file,
      line: __CALLER__.line,
      node: Node.self()
    }
    
    # 将信息转换为Elixir代码格式并保存到文件
    info_content = """
    # 编译时信息
    # 生成时间: #{inspect(info.timestamp)}
    # 源文件: #{info.file}
    # 行号: #{info.line}
    # 节点: #{inspect(info.node)}
    
    unquote: #{inspect(message)}
    """
    
    File.write!(filename, info_content)
    
    # 在编译时打印信息
    IO.puts("编译时信息 - #{message}")
    IO.puts("时间: #{timestamp}")
    IO.puts("保存到文件: #{filename}")
    IO.puts("---")
    
    quote do
      unquote(message)
    end
  end

  defmacro print_ast_info(expression) do
    # 获取当前时间戳
    timestamp = DateTime.utc_now()
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = Path.join(File.cwd!(), "#{random_name}.ex")
    
    # 获取AST表示
    ast = Macro.to_string(expression)
    original_expr = Macro.to_string(expression)
    
    # 准备要保存的信息
    info_content = """
    # AST信息
    # 生成时间: #{inspect(timestamp)}
    # 源文件: #{__CALLER__.file}
    # 行号: #{__CALLER__.line}
    
    # 原始表达式:
    #{original_expr}
    
    # AST表示:
    #{ast}
    """
    
    File.write!(filename, info_content)
    
    # 在编译时打印信息
    IO.puts("AST信息:")
    IO.puts("原始表达式: #{original_expr}")
    IO.puts("AST表示: #{ast}")
    IO.puts("保存到文件: #{filename}")
    IO.puts("---")
    
    quote do
      unquote(expression)
    end
  end
end