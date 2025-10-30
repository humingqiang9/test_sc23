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

# Example usage in different contexts
defmodule TestModule1 do
  require CompileTimeMacro

  def test_function1 do
    IO.puts("Inside TestModule1.test_function1")
    CompileTimeMacro.print_compile_info()
    "Result from test_function1"
  end

  def test_function2 do
    IO.puts("Inside TestModule1.test_function2")
    CompileTimeMacro.print_compile_info()
    "Result from test_function2"
  end
end

defmodule TestModule2 do
  require CompileTimeMacro

  def another_function do
    IO.puts("Inside TestModule2.another_function")
    CompileTimeMacro.print_compile_info()
    "Result from another_function"
  end
end

# Execute the functions to see the macro in action
IO.puts("Calling TestModule1.test_function1...")
TestModule1.test_function1()

IO.puts("\nCalling TestModule1.test_function2...")
TestModule1.test_function2()

IO.puts("\nCalling TestModule2.another_function...")
TestModule2.another_function()