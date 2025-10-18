const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    z: f64 = 0, // По умолчанию z = 0

    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y + self.z * self.z);
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{
        .x = 3.0,
        .y = 4.0,
        .z = 5.0,
    };

    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    // Создаем имя файла из случайных символов
    var filename_buffer: [16]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    for (filename_buffer) |*byte| {
        byte.* = chars[random.intRangeAtMost(usize, 0, chars.len - 1)];
    }
    
    // Добавляем расширение .dat
    var filename = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.dat", .{filename_buffer[0..]});
    defer std.heap.page_allocator.free(filename);

    print("Сохраняем точку в файл: {s}\n", .{filename});
    print("Координаты точки: x={d}, y={d}, z={d}\n", .{ point.x, point.y, point.z });
    print("Расстояние от начала координат: {d}\n", .{point.distanceFromOrigin()});

    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();

    // Записываем данные точки в файл
    try file.writeAll("Point Data:\n");
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "x: {d}\n", .{point.x}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "y: {d}\n", .{point.y}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "z: {d}\n", .{point.z}));
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Distance from origin: {d}\n", .{point.distanceFromOrigin()}));
    
    print("Данные точки успешно сохранены в файл {s}\n", .{filename});
}