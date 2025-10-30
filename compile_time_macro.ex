defmodule CompileTimeMacro do
  @moduledoc """
  Module containing a macro that prints compile-time information 
  and saves it to a randomly named .ex file.
  """

  defmacro print_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # Create compile-time data
    compile_data = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now(),
      node: Node.self()
    }

    # Print compile-time information
    IO.puts("=== Compile-time Information ===")
    IO.puts("File: #{inspect(compile_data.file)}")
    IO.puts("Module: #{inspect(compile_data.module)}")
    IO.puts("Function: #{inspect(compile_data.function)}")
    IO.puts("Line: #{compile_data.line}")
    IO.puts("Timestamp: #{compile_data.timestamp}")
    IO.puts("Node: #{inspect(compile_data.node)}")
    IO.puts("===============================")

    # Generate random filename
    random_name = 
      12 
      |> :crypto.strong_rand_bytes()
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    random_file_path = Path.join(System.tmp_dir!(), random_name)

    # Prepare content to save
    content = """
    # Compile-time Information
    # Generated at: #{compile_data.timestamp}
    #
    # File: #{inspect(compile_data.file)}
    # Module: #{inspect(compile_data.module)}
    # Function: #{inspect(compile_data.function)}
    # Line: #{compile_data.line}
    # Node: #{inspect(compile_data.node)}
    
    # Compile-time data:
    #{inspect(compile_data)}
    """

    # Write to the randomly named file
    File.write!(random_file_path, content)

    IO.puts("Compile-time information saved to: #{random_file_path}")

    # Return a simple value since macros need to return valid AST
    quote do
      unquote(Macro.to_string(compile_data))
    end
  end
end

# Example usage
defmodule ExampleModule do
  require CompileTimeMacro

  def example_function do
    CompileTimeMacro.print_compile_info()
    "Example function executed"
  end
end

# Call the function to see the macro in action
ExampleModule.example_function()