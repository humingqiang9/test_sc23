const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const rand = prng.random();
    
    var filename: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&filename) |*char| {
        char.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const file_extension = ".dat";
    var full_filename: [20]u8 = undefined;
    @memcpy(full_filename[0..16], &filename);
    @memcpy(full_filename[16..20], file_extension);
    
    var file = try std.fs.cwd().createFile(&full_filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point {{x={}, y={}}} saved to file: {s}\n", .{ point.x, point.y, &full_filename });
}