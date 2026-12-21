namespace scene_skin_core;

import std;

inline fn blend2(p0: i64, w0: i64, p1: i64, w1: i64) -> i64 {
    return (p0 * w0 + p1 * w1) / 1000;
}
