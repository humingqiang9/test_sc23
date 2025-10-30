Sub FillCellsUsingLoop()
    ' 使用循环填充Excel单元格的VBA代码示例
    
    Dim i As Integer
    Dim j As Integer
    Dim rowCount As Integer
    Dim colCount As Integer
    
    ' 设置要填充的行数和列数
    rowCount = 10
    colCount = 5
    
    ' 填充单元格A1到E10
    For i = 1 To rowCount
        For j = 1 To colCount
            ' 在单元格中填入值，例如填入行号*列号的结果
            Cells(i, j).Value = "R" & i & "C" & j
            ' 也可以使用数字值
            ' Cells(i, j).Value = i * j
        Next j
    Next i
    
    MsgBox "单元格填充完成！填充了 " & rowCount & " 行 " & colCount & " 列的数据。"
End Sub

Sub FillCellsWithNumbers()
    ' 另一个示例：使用循环填充数字
    Dim i As Integer
    
    ' 在A列填充1到20的数字
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
    
    ' 在B列填充平方数
    For i = 1 To 20
        Cells(i, 2).Value = i ^ 2
    Next i
    
    MsgBox "数字填充完成！"
End Sub

Sub FillCellsWithRandomData()
    ' 使用循环填充随机数据
    Dim i As Integer
    Dim j As Integer
    
    Randomize ' 初始化随机数生成器
    
    For i = 1 To 10
        For j = 1 To 3
            ' 在C1:E10范围内填充随机数（1-100之间）
            Cells(i, j + 2).Value = Int((100 - 1 + 1) * Rnd + 1)
        Next j
    Next i
    
    MsgBox "随机数据填充完成！"
End Sub