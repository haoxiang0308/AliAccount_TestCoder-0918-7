# Test file to demonstrate the compile info macro
defmodule TestModule do
  require CompileInfoMacro

  # Using the macro to print and save compile-time information
  CompileInfoMacro.print_and_save_compile_info()

  def test_function do
    # Using the macro again inside a function to see different context
    CompileInfoMacro.print_and_save_compile_info()
    :test_result
  end
end