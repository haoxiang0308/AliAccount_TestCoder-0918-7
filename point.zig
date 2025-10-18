const std = @import("std");
const print = std.debug.print;
const json = std.json;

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
    // Создание экземпляра структуры точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Вывод информации о точке
    point.display();
    
    // Генерация случайного имени файла
    var random_name_buffer: [20]u8 = undefined;
    var random_name = try generateRandomFileName(&random_name_buffer);
    
    // Открытие файла для записи
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Запись данных точки в файл
    var jsonString = try json.stringifyAlloc(std.heap.page_allocator, point, .{});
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