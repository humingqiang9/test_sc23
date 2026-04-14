// Ejemplo de cadenas interpoladas en Groovy

def nombre = "Groovy"
def version = "4.0"
def año = 2024

// Interpolación básica con $
def saludo = "Hola, bienvenido a ${nombre} versión ${version}"
println saludo

// Interpolación con expresiones
def calculo = "El doble de 5 es ${5 * 2}"
println calculo

// Interpolación con métodos
def mensaje = "El año actual es ${año} y ${nombre} sigue evolucionando"
println mensaje

// Interpolación en cadenas multilínea
def descripcion = """
    Lenguaje: ${nombre}
    Versión: ${version}
    Características: 
    - Sintaxis elegante
    - Interpolación nativa
    - Compatible con Java
"""
println descripcion

// Guardar las cadenas en un archivo
def archivoSalida = new File("cadenas_interpoladas.txt")
archivoSalida.text = """
Cadenas interpoladas generadas:
1. ${saludo}
2. ${calculo}
3. ${mensaje}
4.${descripcion}
"""

println "Cadenas guardadas en: ${archivoSalida.absolutePath}"
