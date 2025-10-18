const std = @import("std");
const json = std.json;
const print = std.debug.print;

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
    // Создание нескольких экземпляров структуры точки с разными координатами
    var points = [_]Point{
        Point{ .x = 1.0, .y = 2.0 },
        Point{ .x = 5.5, .y = 8.3 },
        Point{ .x = -3.2, .y = 4.7 },
        Point{ .x = 0.0, .y = 0.0 },
    };
    
    // Вывод информации о точках
    for (points) |point| {
        point.display();
    }
    
    // Генерация случайного имени файла
    var random_name_buffer: [20]u8 = undefined;
    var random_name = try generateRandomFileName(&random_name_buffer);
    
    // Открытие файла для записи
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Запись данных точек в файл
    var jsonString = try json.stringifyAlloc(std.heap.page_allocator, points, .{});
    defer std.heap.page_allocator.free(jsonString);
    try file.writeAll(jsonString);
    
    print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName(buffer: []u8) ![]u8 {
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    var i: usize = 0;
    const seed = @as(u64, @intFromPtr(buffer));
    var prng = std.rand.DefaultPrng.init(seed);
    const random = prng.random();
    
    while (i < buffer.len - 5) { // -5 для оставления места под ".json"
        buffer[i] = chars[random.intRangeAtMost(usize, 0, chars.len - 1)];
        i += 1;
    }
    @memcpy(buffer[i..i+5], ".json");
    return buffer[0..i+5];
}