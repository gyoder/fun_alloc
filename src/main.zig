const std = @import("std");
const fun_alloc = @import("fun_alloc");
const prot = std.posix.PROT;

pub fn main() !void {
    // const flags: prot = .{ .READ = true, .WRITE = true };
    const out = try std.posix.mmap(null, std.heap.pageSize(), 0x3, .{ .TYPE = .PRIVATE, .ANONYMOUS = true }, -1, 0);
    std.debug.print("{*}\n", .{out.ptr});
    const out_again = try std.posix.mmap(null, std.heap.pageSize(), 0x3, .{ .TYPE = .PRIVATE, .ANONYMOUS = true }, -1, 0);
    std.debug.print("{*}\n", .{out_again.ptr});
    while (true) {}
}
