// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
};

// Функция для создания новой точки
fn createPoint(x: f64, y: f64) Point {
    return Point{ .x = x, .y = y };
}

// Пример использования
pub fn main() void {
    const point = createPoint(3.5, 7.2);
    
    // Вывод информации о точке
    std.debug.print("Point coordinates: x={}, y={}\n", .{ point.x, point.y });
}

const std = @import("std");