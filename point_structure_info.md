# Структура точки и бинарный формат

## Определение структуры в Zig

```zig
const Point = struct {
    x: f32,  // 32-битное число с плавающей точкой
    y: f32,  // 32-битное число с плавающей точкой
};
```

## Бинарное представление

Структура Point занимает 8 байт в памяти:
- Первые 4 байта: значение x (f32)
- Следующие 4 байта: значение y (f32)

## Соответствие сгенерированному файлу

Сгенерированный файл `xpfu6y03lux1humd.dat` содержит бинарные данные точки с координатами (3.14, 2.71), упакованные в формат f32,f32 в порядке little-endian.

## Проверка содержимого файла

Файл можно проверить с помощью следующего Python-скрипта:

```python
import struct

with open('xpfu6y03lux1humd.dat', 'rb') as f:
    data = f.read()
    x, y = struct.unpack('ff', data)
    print(f'Point from file: x={x}, y={y}')
```

## Сопоставление с Zig

При наличии установленного Zig, можно считать файл следующим образом:

```zig
const std = @import("std");

const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    var file = try std.fs.cwd().openFile("xpfu6y03lux1humd.dat", .{});
    defer file.close();
    
    var point: Point = undefined;
    _ = try file.read(std.mem.asBytes(&point));
    
    std.debug.print("Point from file: x={}, y={}\n", .{ point.x, point.y });
}
```