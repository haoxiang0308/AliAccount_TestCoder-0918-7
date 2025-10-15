Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet with a title, headers, borders, and autofit.
    '

    ' Set the title in cell A1 and format it
    Range("A1").Value = "Monthly Sales Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 16
    Range("A1").Interior.Color = RGB(79, 129, 189)
    Range("A1").Font.Color = RGB(255, 255, 255)
    Range("A1:C1").Merge
    
    ' Add headers
    Range("A3").Value = "Product"
    Range("B3").Value = "Units Sold"
    Range("C3").Value = "Revenue"
    
    ' Format headers
    Range("A3:C3").Font.Bold = True
    Range("A3:C3").Interior.Color = RGB(217, 225, 242)
    
    ' Add some sample data below headers
    Range("A4").Value = "Widget A"
    Range("B4").Value = 150
    Range("C4").Value = 1500
    
    Range("A5").Value = "Widget B"
    Range("B5").Value = 200
    Range("C5").Value = 3000
    
    ' Add borders to data range
    Range("A3:C5").Borders.LineStyle = xlContinuous
    
    ' Autofit columns
    Columns("A:C").AutoFit
    
    ' Adjust row height for title
    Rows("1:1").RowHeight = 30
    
End Sub