defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # Generate a random filename
    random_suffix = :rand.uniform(1000000) |> Integer.to_string()
    filename = "compile_info_#{random_suffix}.ex"

    # Compile-time information to save
    info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now()
    }

    # Print the information at compile time
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(file)}")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("Function: #{inspect(function)}")
    IO.puts("Line: #{inspect(line)}")
    IO.puts("Timestamp: #{inspect(info.timestamp)}")

    # Convert info to Elixir code representation
    info_content = """
    # Compile-time information generated at #{DateTime.to_iso8601(info.timestamp)}
    %{
      file: #{inspect(info.file)},
      module: #{inspect(info.module)},
      function: #{inspect(info.function)},
      line: #{inspect(info.line)},
      timestamp: #{inspect(info.timestamp)}
    }
    """

    # Write the information to the randomly named file
    File.write!(filename, info_content)
    IO.puts("Compile-time information saved to: #{filename}")

    # The macro expands to a simple :ok atom
    quote do
      :ok
    end
  end
end