const std = @import("std");
const print = std.debug.print;
const File = std.fs.File;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке
    point.display();
    
    // Создаем случайное имя файла
    var random_name: [16]u8 = undefined;
    std.crypto.random.bytes(&random_name);
    
    // Преобразуем байты в шестнадцатеричное представление для имени файла
    var file_name: [33]u8 = undefined;
    _ = std.fmt.bufPrint(&file_name, "{}", .{std.fmt.fmtSliceHexLower(&random_name)}) catch "point_data.txt";
    
    // Добавляем расширение .txt
    var full_name: [37]u8 = undefined;
    var full_name_len = try std.fmt.bufPrint(&full_name, "{s}.txt", .{file_name[0..32]});
    full_name[full_name_len] = 0; // null terminate для безопасности
    
    // Открываем файл для записи
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const file = try std.fs.cwd().createFile(full_name[0..full_name_len], .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates:\nx: {}\ny: {}", .{ point.x, point.y });
    
    print("Point data saved to file: {s}\n", .{full_name[0..full_name_len]});
}