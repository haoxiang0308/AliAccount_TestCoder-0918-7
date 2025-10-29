defmodule Example do
  require CompileInfoMacro

  def test_function do
    # 使用宏打印编译时信息并保存到随机命名的文件
    info = CompileInfoMacro.print_and_save_compile_info()
    IO.puts("Macro returned: #{inspect(info)}")
  end
end

# 调用函数以测试宏
Example.test_function()