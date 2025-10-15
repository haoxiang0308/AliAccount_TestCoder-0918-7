defmodule Example do
  require CompilerInfo

  # 使用宏打印编译时信息
  CompilerInfo.print_compile_time_info("这是第一个编译时消息")
  
  # 定义一个函数，其中也使用宏
  def test_function do
    CompilerInfo.print_compile_time_info("这是函数内的编译时消息")
    :ok
  end
  
  # 使用宏打印AST信息
  CompilerInfo.print_ast_info(2 + 2)
  
  # 另一个AST示例
  CompilerInfo.print_ast_info(if true, do: "条件为真", else: "条件为假")
end