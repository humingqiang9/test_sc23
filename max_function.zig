// Función Zig que devuelve el máximo de dos números
fn max(a: i32, b: i32) i32 {
    return if (a > b) a else b;
}

// Ejemplo de uso
pub fn main() void {
    const result = max(5, 10);
    // Imprimir el resultado (esto requiere std.debug.print)
    // Para simplificar, solo mostramos el valor en una variable
    _ = result;
}