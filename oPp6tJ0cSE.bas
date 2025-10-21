' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add its value to the total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    ' Return the calculated sum
    SumCells = total
End Function

' Alternative version using Excel's built-in SUM function
Function SumCellsSimple(rng As Range) As Double
    SumCellsSimple = Application.WorksheetFunction.Sum(rng)
End Function

' Subroutine to demonstrate how to use the function
Sub ExampleUsage()
    ' Example: Calculate sum of cells A1:A10
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    
    ' Display the result
    MsgBox "Sum of range A1:A10 is: " & result
End Sub