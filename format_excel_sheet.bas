Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set the worksheet to work with (using ActiveSheet or specify a sheet)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming first row contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 140)  ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Apply formatting to data range (excluding header)
    Dim dataRange As Range
    Set dataRange = ws.Range(ws.Cells(2, 1), ws.Cells(lastRow, lastCol))
    
    ' Format even rows with light gray background
    Dim i As Long
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242)
        End If
    Next i
    
    ' Add borders to the data range
    With dataRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format the entire used range
    With ws.UsedRange
        .VerticalAlignment = xlTop
    End With
    
    ' Format any currency columns (this is a simple example - you can modify based on your needs)
    ' Here we'll assume columns that have "Amount" or "Price" in the header should be formatted as currency
    Dim col As Long
    For col = 1 To lastCol
        If InStr(UCase(ws.Cells(1, col).Value), "AMOUNT") > 0 Or _
           InStr(UCase(ws.Cells(1, col).Value), "PRICE") > 0 Or _
           InStr(UCase(ws.Cells(1, col).Value), "COST") > 0 Then
            ws.Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub