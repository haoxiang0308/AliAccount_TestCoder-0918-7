const std = @import("std");
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Generate random filename
    var seed: u64 = @bitCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    const rand = prng.random();
    
    var filename_buffer: [64]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.txt", .{rand.int(u32)});
    
    // Write point data to file
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    try file.writer().print("Point coordinates: x={}, y={}\n", .{ point.x, point.y });
    
    std.debug.print("Point data saved to: {s}\n", .{filename});
}