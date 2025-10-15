const std = @import("std");

fn fibo(n: u32) u32 {
    if (n <= 1) {
        return n;
    } else {
        return fibo(n - 1) + fibo(n - 2);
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
    const n = try std.fmt.parseInt(u32, args[2], 10);

    var sum: f64 = 0.0;
    var i: usize = 0;
    while (i < 3) : (i += 1) {
        const start = std.time.nanoTimestamp();
        _ = fibo(n);
        const end = std.time.nanoTimestamp();
        const duration = @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0;
        sum += duration;
    }

    try stdout.print("{d:.9} {s}\n", .{ sum / 3.0, label });
}
