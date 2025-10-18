defmodule ExampleUsage do
  require CompileTimeMacro

  def example_function do
    CompileTimeMacro.print_and_save_compile_info()
  end

  defmacro example_macro do
    CompileTimeMacro.print_and_save_compile_info()
    quote do
      "Macro executed"
    end
  end
end