const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для создания новой точки
    fn init(x_val: f64, y_val: f64) Point {
        return Point{ .x = x_val, .y = y_val };
    }
    
    // Метод для вычисления расстояния до начала координат
    fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

pub fn main() !void {
    // Создаем точку
    var point = Point.init(3.0, 4.0);
    
    // Выводим информацию о точке
    print("Point coordinates: ({d}, {d})\n", .{ point.x, point.y });
    print("Distance from origin: {d}\n", .{ point.distanceFromOrigin() });
    
    // Создаем файл со случайным именем для сохранения информации о точке
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var buf: [64]u8 = undefined;
    const random_name = try std.fmt.bufPrint(&buf, "point_data_{}.txt", .{std.time.milliTimestamp()});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates: (");
    try file.writeAll(try std.fmt.allocPrint(allocator, "{d}", .{point.x}));
    try file.writeAll(", ");
    try file.writeAll(try std.fmt.allocPrint(allocator, "{d}", .{point.y}));
    try file.writeAll(")\n");
    try file.writeAll("Distance from origin: ");
    try file.writeAll(try std.fmt.allocPrint(allocator, "{d}", .{point.distanceFromOrigin()}));
    try file.writeAll("\n");
    
    print("Point data saved to file: {s}\n", .{random_name});
}