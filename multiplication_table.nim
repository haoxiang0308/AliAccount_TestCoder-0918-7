import strutils

proc printMultiplicationTable(n: int) =
  ## Prints an n x n multiplication table
  # Print the header row
  stdout.write("   |")
  for i in 1..n:
    stdout.write(intToStr(i).align(4))
  echo ""
  
  # Print separator line
  stdout.write("---|")
  for i in 1..n:
    stdout.write("----")
  echo ""
  
  # Print each row
  for i in 1..n:
    stdout.write(intToStr(i).align(3) & "|")
    for j in 1..n:
      stdout.write(intToStr(i * j).align(4))
    echo ""

# Example usage
printMultiplicationTable(10)