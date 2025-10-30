# Elixir Compile-Time Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Features

- **Compile-time Information**: The macro captures and displays various compile-time details including:
  - File name
  - Module name
  - Function name and arity
  - Line number
  - Timestamp
  - Node information

- **Random File Generation**: Creates a randomly named `.ex` file in the system's temporary directory containing the compile-time information.

- **Macro Implementation**: Uses Elixir's `__CALLER__` to access compile-time context information.

## Files

- `compile_time_macro.ex`: The main implementation with example usage
- `test_macro.exs`: A more comprehensive test demonstrating the macro in different contexts
- `README.md`: This documentation file

## How It Works

The macro `print_compile_info/0` uses Elixir's compile-time introspection capabilities to gather information about where it's being called from. It then:

1. Prints the compile-time information to the console
2. Generates a random filename using cryptographic random bytes
3. Saves the compile-time information to a file in the system's temporary directory
4. Returns a valid AST as required by Elixir macros

## Usage

To run the examples:

```bash
elixir compile_time_macro.ex
```

Or for the comprehensive test:

```bash
elixir test_macro.exs
```

Each execution of the macro will create a new randomly named `.ex` file in your system's temporary directory with the compile-time information.