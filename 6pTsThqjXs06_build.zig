const std = @import("std");

// This is a combined file that serves both as a simple Zig program and build file
// The main function for the program
pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    try stdout.print("Hello, Zig! This is a simple program.\n", .{});
}

// The build function for building the program
pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe = b.addExecutable(.{
        .name = "simple_program",
        .root_source_file = b.path("6pTsThqjXs06_build.zig"), // This file
        .target = target,
        .optimize = optimize,
    });

    b.installArtifact(exe);

    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const run_step = b.step("run", "Run the simple program");
    run_step.dependOn(&run_cmd.step);
}