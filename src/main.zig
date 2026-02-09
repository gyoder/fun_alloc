// zig fmt: off
const std = @import("std");
const fun_alloc = @import("fun_alloc");

const HeaderType = enum {unallocated, sentinal, allocated, fencepost, };

const Links = struct {
    next: *Header,
    prev: *Header,
};

const Header = struct {
    size: usize,
    left_size: usize,
    payload: union(HeaderType) {
        unallocated: Links,
        sentinel: Links,
        allocated: *anyopaque,
        fencepost: void
    }
};

pub fn main() !void {
    // const flags: prot = .{ .READ = true, .WRITE = true };
    const out = try std.posix.mmap(null, std.heap.pageSize(), 0x3, .{ .TYPE = .PRIVATE, .ANONYMOUS = true }, -1, 0);
    std.debug.print("{*}\n", .{out.ptr});
    const out_again = try std.posix.mmap(null, std.heap.pageSize(), 0x3, .{ .TYPE = .PRIVATE, .ANONYMOUS = true }, -1, 0);
    std.debug.print("{*}\n", .{out_again.ptr});
    const h: Header = .{};
    h.payload.
    std.debug.print("{}\n", .{@sizeOf(Header)});
}
