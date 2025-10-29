proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of the specified size (default 10x10)
  # Print header row
  stdout.write("   |")
  for i in 1..size:
    stdout.write align($i, 4)
  echo ""
  
  # Print separator
  stdout.write("---|")
  for i in 1..size:
    stdout.write "----"
  echo ""
  
  # Print multiplication table
  for i in 1..size:
    stdout.write align($i, 3) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    echo ""

# Example usage
printMultiplicationTable(10)