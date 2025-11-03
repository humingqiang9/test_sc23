const std = @import("std");

const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Открываем файл, созданный с помощью Python скрипта
    var file = try std.fs.cwd().openFile("xpfu6y03lux1humd.dat", .{});
    defer file.close();
    
    var point: Point = undefined;
    _ = try file.read(std.mem.asBytes(&point));
    
    std.debug.print("Point from file: x={}, y={}\n", .{ point.x, point.y });
}