const std = @import("std");
const adventofcode2025 = @import("adventofcode2025");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const alloc = gpa.allocator();

    const args = try std.process.argsAlloc(alloc);
    defer std.process.argsFree(alloc, args);

    if (args.len < 2) {
        return usage(args[0]);
    }

    const cmd = args[1];

    if (std.mem.eql(u8, cmd, "1")) {
        try problem1();
    } else if (std.mem.eql(u8, cmd, "1.2")) {
        try problem1_2();
    } else {
        return usage(args[0]);
    }
}

pub fn usage(exe: []const u8) !void {
    std.debug.print("Usage: {s} <day[.part]>\n", .{exe});
}

pub fn problem1() !void {
    std.debug.print("Problem 1\n", .{});
}

pub fn problem1_2() !void {
    std.debug.print("Problem 1.2\n", .{});
}

test "simple test" {
    const gpa = std.testing.allocator;
    var list: std.ArrayList(i32) = .empty;
    defer list.deinit(gpa); // Try commenting this out and see if zig detects the memory leak!
    try list.append(gpa, 42);
    try std.testing.expectEqual(@as(i32, 42), list.pop());
}

test "fuzz example" {
    const Context = struct {
        fn testOne(context: @This(), input: []const u8) anyerror!void {
            _ = context;
            // Try passing `--fuzz` to `zig build test` and see if it manages to fail this test case!
            try std.testing.expect(!std.mem.eql(u8, "canyoufindme", input));
        }
    };
    try std.testing.fuzz(Context{}, Context.testOne, .{});
}
