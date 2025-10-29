' VBA function to calculate the sum of cells in a given range
Function SumCells(rng As Range) As Double
    ' This function takes a range as input and returns the sum of all cells in that range
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative implementation with error handling
Function SumCellsWithErrorHandling(rng As Range) As Variant
    On Error GoTo ErrorHandler
    SumCellsWithErrorHandling = Application.WorksheetFunction.Sum(rng)
    Exit Function
    
ErrorHandler:
    SumCellsWithErrorHandling = "Error: " & Err.Description
End Function

' Example usage function that demonstrates how to use the sum function
Sub ExampleUsage()
    ' Example: Calculate sum of cells A1 to A10
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    
    ' Output the result to cell B1
    Range("B1").Value = "Sum: " & result
End Sub