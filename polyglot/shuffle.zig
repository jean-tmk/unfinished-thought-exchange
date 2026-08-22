const std = @import("std");
pub fn shuffledIndices(comptime count: usize, seed: u64) [count]usize {
    var result: [count]usize = undefined;
    for (&result, 0..) |*slot, index| slot.* = index;
    var random = std.Random.DefaultPrng.init(seed);
    random.random().shuffle(usize, &result);
    return result;
}
pub fn ticket(number: usize, buffer: []u8) ![]const u8 { return std.fmt.bufPrint(buffer, "{d:0>3}-{c}", .{ number % 999, @as(u8, 'A') + @as(u8, @intCast(number % 7)) }); }
