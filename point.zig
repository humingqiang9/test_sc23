const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: [32]u8 = [_]u8{0} ** 32, // необязательное имя точки

    // Метод для инициализации точки
    pub fn init(x_val: f64, y_val: f64) Point {
        return Point{
            .x = x_val,
            .y = y_val,
        };
    }

    // Метод для установки имени точки
    pub fn setName(self: *Point, name_str: []const u8) void {
        // Копируем имя в массив, обнуляем остаток
        for (self.name) |*byte| {
            byte.* = 0;
        }
        for (name_str, 0..) |char, i| {
            if (i >= self.name.len) break;
            self.name[i] = char;
        }
    }

    // Метод для вывода информации о точке
    pub fn printInfo(self: Point) void {
        print("Point: ({d}, {d})", .{ self.x, self.y });
        if (self.name[0] != 0) {
            var len: usize = 0;
            while (len < self.name.len and self.name[len] != 0) {
                len += 1;
            }
            if (len > 0) {
                print(" Name: {s}", .{self.name[0..len]});
            }
        }
        print("\n", .{});
    }
};

pub fn main() !void {
    // Создаём экземпляр структуры Point
    var point = Point.init(10.5, 20.3);
    point.setName("MyPoint");
    
    // Выводим информацию о точке
    point.printInfo();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var random_name: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (random_name) |*char| {
        char.* = charset[rand.intRangeAtMost(usize, 0, charset.len - 1)];
    }
    
    // Добавляем расширение .dat
    var filename: [20]u8 = undefined;
    @memcpy(filename[0..16], &random_name);
    @memcpy(filename[16..20], ".dat");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename[0..20], .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeStruct(point);
    
    print("Point saved to file: {s}\n", .{filename[0..20]});
}