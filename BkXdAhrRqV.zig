// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Создаем экземпляр точки
const point = Point{
    .x = 3.5,
    .y = 7.2,
};

// Функция для вывода информации о точке
pub fn printPoint(p: Point) void {
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ p.x, p.y });
}
