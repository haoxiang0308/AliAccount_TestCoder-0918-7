# 加载宏定义
Code.require_file("compiler_macro.ex")

# 使用宏
defmodule TestModule2 do
  require CompilerInfo
  
  def another_test do
    # 这将再次触发宏的执行，生成另一个随机命名的文件
    compile_info = CompilerInfo.print_and_save_compile_info()
    IO.puts("在另一个函数中访问编译信息:")
    IO.inspect(compile_info)
  end
end

# 调用函数
TestModule2.another_test()