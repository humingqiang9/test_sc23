Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Format column A
    With ws.Columns("A")
        .ColumnWidth = 20
        .HorizontalAlignment = xlLeft
    End With
    
    ' Format other data columns
    With ws.Range("B:Z")  ' Assuming up to column Z
        .ColumnWidth = 15
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242)  ' Light gray
    Next i
    
    ' Format numbers in the sheet
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Text, ".") > 0 Then
                ' Format as decimal number
                cell.NumberFormat = "#,##0.00"
            Else
                ' Format as integer
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub