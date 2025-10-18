proc printMultiplicationTable(n: int) =
  ## Prints a multiplication table of size n x n
  # Print header row
  stdout.write("    ")
  for i in 1..n:
    stdout.write($i & " ")
  stdout.write("\n")
  
  # Print separator line
  stdout.write("    ")
  for i in 1..n:
    stdout.write("--")
  stdout.write("\n")
  
  # Print each row
  for i in 1..n:
    stdout.write($i & " | ")
    for j in 1..n:
      stdout.write($(i * j) & " ")
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)