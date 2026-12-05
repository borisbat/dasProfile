const std = @import("std");
const profile = @import("profile.zig");

const Vec3 = [3]f32; // a float3 is three floats, 12 bytes, as a das struct field keeps it

const Object = extern struct {
    position: Vec3,
    velocity: Vec3,
};

const count = 50000;
var objects: [count]Object = undefined;

noinline fn simI(objs: []Object) void {
    for (objs) |*obj| {
        const position: @Vector(3, f32) = obj.position;
        const velocity: @Vector(3, f32) = obj.velocity;
        obj.position = position + velocity;
    }
}

noinline fn sim2I(objs: []Object, times: u32) void {
    var i: u32 = 0;
    while (i < times) : (i += 1) simI(objs);
}

fn run(_: void) void {
    sim2I(&objects, 10);
}

pub fn main(init: std.process.Init) !void {
    for (&objects, 0..) |*obj, i| {
        const f: f32 = @floatFromInt(i);
        obj.position = .{ f, f + 1.0, f + 2.0 };
        obj.velocity = .{ 1.0, 2.0, 3.0 };
    }
    try profile.profile(init, "particles kinematics", run, {});
}
