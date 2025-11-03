' VBA代码：使用循环填充Excel单元格
Sub FillCellsWithLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 填充A列到E列，第1行到第10行
    For i = 1 To 10
        For j = 1 To 5
            ' 在单元格中填入值，格式为 "行_列"
            Cells(i, j).Value = "R" & i & "C" & j
        Next j
    Next i
    
    ' 设置标题行
    Cells(1, 1).Value = "Column A"
    Cells(1, 2).Value = "Column B"
    Cells(1, 3).Value = "Column C"
    Cells(1, 4).Value = "Column D"
    Cells(1, 5).Value = "Column E"
    
    MsgBox "单元格填充完成！"
End Sub

' 另一个示例：使用For Each循环填充单元格
Sub FillCellsUsingForEach()
    Dim cell As Range
    Dim counter As Integer
    
    counter = 1
    
    ' 填充A1到A10单元格
    For Each cell In Range("A1:A10")
        cell.Value = "Value " & counter
        counter = counter + 1
    Next cell
    
    MsgBox "使用For Each循环填充完成！"
End Sub

' 使用Do While循环的示例
Sub FillCellsUsingDoWhile()
    Dim i As Integer
    i = 1
    
    ' 填充B列的前10个单元格
    Do While i <= 10
        Cells(i, 2).Value = "B" & i
        i = i + 1
    Loop
    
    MsgBox "使用Do While循环填充完成！"
End Sub