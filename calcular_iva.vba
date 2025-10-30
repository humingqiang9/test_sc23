Function CalcularIVA(importe As Double, tasaIVA As Double) As Double
    ' Calcula el IVA a partir del importe y la tasa de IVA
    CalcularIVA = importe * (tasaIVA / 100)
End Function

Sub EjemploUso()
    ' Ejemplo de uso de la función CalcularIVA
    Dim importe As Double
    Dim tasaIVA As Double
    Dim iva As Double
    
    importe = 100 ' Ejemplo de importe
    tasaIVA = 19 ' Ejemplo de tasa de IVA (19%)
    
    iva = CalcularIVA(importe, tasaIVA)
    
    Debug.Print "El IVA es: " & iva
End Sub