// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для получения расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

// Функция для сохранения точки в файл
pub fn savePointToFile(point: Point, filename: []const u8) !void {
    const std = @import("std");
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("Point({d}, {d})\n", .{ point.x, point.y });
}

// Пример использования
pub fn main() !void {
    const point = Point.init(3.5, 4.2);
    
    // Генерируем случайное имя файла
    const std = @import("std");
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    const rand = prng.random();
    
    // Создаем имя файла со случайным числом
    var filename_buffer: [32]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.txt", .{rand.int(u32)});
    
    try savePointToFile(point, filename);
    std.debug.print("Point saved to file: {s}\n", .{filename});
}