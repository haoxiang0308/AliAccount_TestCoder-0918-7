# Template to generate repetitive code in Nim
import std/[
  random,
  strutils,
  times
]

# Example template that generates repetitive code patterns
template generateRepeatedCode(name: string, count: int, body: untyped): untyped =
  ## Generates repeated code blocks with a specified name and count
  for i in 0..<count:
    block:
      let idx = i
      echo "Generating block ", name, " #", idx
      body

# Another template for creating multiple similar procedures
template createMultipleProcs(procNamePrefix: string, count: int, returnType: typed, body: untyped): untyped =
  ## Creates multiple procedures with similar structure
  for i in 0..<count:
    var procName = ident(procNamePrefix & $i)
    quote do:
      proc `procName`(): `returnType` =
        echo "Executing ", `procNamePrefix`, " ", `i`
        body

# Template for generating repetitive variable declarations
template declareMultipleVars(varPrefix: string, count: int, varType: typed): untyped =
  ## Declares multiple variables with a common prefix
  for i in 0..<count:
    var varName = ident(varPrefix & $i)
    quote do:
      var `varName`: `varType`

# Example usage of the templates
when isMainModule:
  # Example 1: Generate repeated code blocks
  echo "Example 1: Repeated code blocks"
  generateRepeatedCode("loop", 3):
    echo "  Inside loop body"
  
  echo ""
  
  # Example 2: Declare multiple variables
  echo "Example 2: Multiple variable declarations"
  declareMultipleVars("myVar", 5, int)
  for i in 0..4:
    var varName = "myVar" & $i
    echo "Declared variable: ", varName
  
  echo ""
  
  # Example 3: Create multiple procedures (this would be more complex to demonstrate)
  echo "Example 3: Template for multiple procedures"
  echo "Template created for procedure generation"