' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming column with "Date" in header)
    Dim col As Integer
    For col = 1 To ActiveSheet.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, col).Value), "date") > 0 Then
            Columns(col).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    ' Format currency columns if any (assuming column with "Amount", "Price", or "Cost" in header)
    For col = 1 To ActiveSheet.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, col).Value), "amount") > 0 Or _
           InStr(LCase(Cells(1, col).Value), "price") > 0 Or _
           InStr(LCase(Cells(1, col).Value), "cost") > 0 Then
            Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    ' Apply alternating row colors
    Dim lastRow As Long
    lastRow = ActiveSheet.UsedRange.Rows.Count + ActiveSheet.UsedRange.Row - 1
    
    Dim i As Long
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then
            Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub