' VBA Function to calculate sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all numeric values
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function with error handling
Function SafeSumCells(rng As Range) As Variant
    On Error GoTo ErrorHandler
    
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) And Not IsEmpty(cell.Value) Then
            total = total + CDbl(cell.Value)
        End If
    Next cell
    
    SafeSumCells = total
    Exit Function
    
ErrorHandler:
    SafeSumCells = CVErr(xlErrValue)
End Function