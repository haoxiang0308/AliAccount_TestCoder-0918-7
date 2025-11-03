' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Cells.EntireColumn.AutoFit
    
    ' Format header row (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to used range
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black color
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Format numeric columns (if any) with number format
    Dim j As Long
    For j = 1 To lastCol
        If IsNumeric(ws.Cells(2, j).Value) Or IsNumeric(ws.Cells(3, j).Value) Then
            ws.Columns(j).NumberFormat = "#,##0.00"
        End If
    Next j
    
    ' Adjust row height for better readability
    ws.Rows.AutoFit
    
    MsgBox "Excel sheet formatted successfully!", vbInformation, "Format Complete"
End Sub