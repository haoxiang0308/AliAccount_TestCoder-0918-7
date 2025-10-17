' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative implementation that handles errors
Function SafeSumCells(rng As Range) As Double
    On Error GoTo ErrorHandler
    SafeSumCells = Application.WorksheetFunction.Sum(rng)
    Exit Function
    
ErrorHandler:
    SafeSumCells = 0 ' Return 0 if there's an error
End Function

' Subroutine to demonstrate usage
Sub ExampleUsage()
    ' Example of how to use the function
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
End Sub