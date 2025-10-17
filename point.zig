const std = @import("std");
const print = std.debug.print;
const File = std.fs.File;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn format(self: Point, comptime fmt: []const u8, options: std.fmt.FormatOptions, writer: anytype) !void {
        _ = fmt;
        _ = options;
        try writer.print("Point({d}, {d})", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    // Создаем буфер для случайного имени файла
    var file_name_buffer: [20]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    for (&file_name_buffer) |*byte| {
        byte.* = charset[random.uintAtMost(usize, charset.len - 1)];
    }
    
    // Добавляем расширение .txt
    var file_name = try std.fmt.bufPrint(&file_name_buffer, "{s}.txt", .{});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "{d}, {d}", .{ point.x, point.y }));
    
    print("Точка {any} сохранена в файл {s}\n", .{ point, file_name });
}