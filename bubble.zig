const std = @import("std");

fn bubble(arr: []i32) void {
    const n = arr.len;
    var i: usize = 0;
    while (i < n) : (i += 1) {
        var j: usize = 0;
        while (j < n - i - 1) : (j += 1) {
            if (arr[j] > arr[j + 1]) {
                const temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len < 3) {
        return error.NotEnoughArguments;
    }

    const label = args[1];
    const n = try std.fmt.parseInt(usize, args[2], 10);

    var prng = std.rand.DefaultPrng.init(0);
    const random = prng.random();

    var sum: f64 = 0.0;
    var i: usize = 0;
    while (i < 3) : (i += 1) {
        const arr = try allocator.alloc(i32, n);
        var k: usize = 0;
        while (k < n) : (k += 1) {
            arr[k] = @as(i32, @intCast(random.intRangeAtMost(i32, 0, @as(i32, @intCast(n)))));
        }

        const start = std.time.nanoTimestamp();
        bubble(arr);
        const end = std.time.nanoTimestamp();
        const duration = @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0;
        sum += duration;
    }

    try stdout.print("{d:.9} {s}\n", .{ sum / 3.0, label });
}
