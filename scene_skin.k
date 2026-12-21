namespace scene_skin;

import std;
import .internal.scene_skin_core;

struct SkinVertex {
    bone_count: i64 = 4,
    b0:         i64 = 0,
    b1:         i64 = 1,
    w0:         i64 = 600,
    w1:         i64 = 400,
    p0:         i64 = 100,
    p1:         i64 = 200,
}

struct SkinnedPos {
    ok:  bool = false,
    rc:  i64  = 0,
    pos: i64  = 0,
}

inline fn skin_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "bone_index_out_of_bounds"; }
    if rc == 2 { return "negative_skin_weight"; }
    if rc == 3 { return "unnormalized_skin_weights"; }
    return "unknown_error";
}

inline fn apply_skin(req: SkinVertex&) -> SkinnedPos {
    if req.bone_count <= 0 || req.b0 < 0 || req.b0 >= req.bone_count || req.b1 < 0 || req.b1 >= req.bone_count {
        return SkinnedPos { ok: false, rc: 1, .. };
    }
    if req.w0 < 0 || req.w1 < 0 {
        return SkinnedPos { ok: false, rc: 2, .. };
    }
    if req.w0 + req.w1 != 1000 {
        return SkinnedPos { ok: false, rc: 3, .. };
    }
    return SkinnedPos { ok: true, rc: 0, pos: scene_skin_core::blend2(req.p0, req.w0, req.p1, req.w1) };
}
