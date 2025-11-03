// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.5,
        .y = 7.2,
    };
    
    // Печатаем информацию о точке (для демонстрации)
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
}