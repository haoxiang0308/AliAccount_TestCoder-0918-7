// Определение структуры точки в Zig
const Point = struct {
    x: f32,
    y: f32,
    
    // Конструктор для создания новой точки
    pub fn init(px: f32, py: f32) Point {
        return Point{ .x = px, .y = py };
    }
    
    // Метод для вычисления расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для строкового представления точки
    pub fn toString(self: Point, buffer: []u8) ![]const u8 {
        return std.fmt.bufPrint(buffer, "Point({d}, {d})", .{ self.x, self.y });
    }
};

// Пример использования структуры Point
const std = @import("std");

pub fn main() !void {
    // Создаем точку
    const point = Point.init(3.5, 4.2);
    
    // Выводим информацию о точке
    std.debug.print("Created point: x={}, y={}\n", .{ point.x, point.y });
    
    // Вычисляем расстояние от начала координат
    const distance = point.distanceFromOrigin();
    std.debug.print("Distance from origin: {d}\n", .{distance});
    
    // Генерируем случайное имя файла
    var seed: u64 = undefined;
    try std.posix.getrandom(std.mem.asBytes(&seed));
    var prng = std.rand.Xoshiro256.init(seed);
    const rand = prng.random();
    
    // Создаем имя файла со случайным числом
    var filename_buffer: [64]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.dat", .{rand.int(u32)});
    
    // Сохраняем информацию о точке в файл
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем координаты точки в файл
    try file.writer().print("x: {}, y: {}", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{filename});
}