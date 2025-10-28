// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
};

// Функция для создания новой точки
fn createPoint(x: f64, y: f64) Point {
    return Point{ .x = x, .y = y };
}

// Основная функция
pub fn main() !void {
    // Создаем точку
    var point = createPoint(3.14, 2.71);
    
    // Выводим информацию о точке
    const std = @import("std");
    std.debug.print("Point: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Создаем случайное имя файла
    var buf: [64]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&buf, "point_data_{}.dat", .{std.time.timestamp()});
    
    // Сохраняем в файл
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}