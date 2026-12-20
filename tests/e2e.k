import std;
import scene_skin from "..";

fn main() {
    var v = scene_skin::SkinVertex { bone_count: 4, b0: 0, b1: 1, w0: 600, w1: 400, p0: 100, p1: 200 };
    let r = scene_skin::apply_skin(v);
    assert(r.ok && r.pos == 140);

    var bad = scene_skin::SkinVertex { bone_count: 4, b0: 0, b1: 1, w0: 500, w1: 400, p0: 100, p1: 200 };
    let e = scene_skin::apply_skin(bad);
    assert(!e.ok && e.rc == 3);
    assert(scene_skin::skin_diagnostic(e.rc) == "unnormalized_skin_weights");
    assert(scene_skin::skin_diagnostic(0) == "ok");
    assert(scene_skin::skin_diagnostic(1) == "bone_index_out_of_bounds");
    assert(scene_skin::skin_diagnostic(2) == "negative_skin_weight");
    assert(scene_skin::skin_diagnostic(3) == "unnormalized_skin_weights");
    assert(scene_skin::skin_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_skin::SkinVertex { bone_count: 0, b0: 0, b1: 1, w0: 600, w1: 400, p0: 100, p1: 200 };
    let cov_r_1 = scene_skin::apply_skin(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = scene_skin::SkinVertex { bone_count: 4, b0: 0, b1: 1, w0: -1, w1: 400, p0: 100, p1: 200 };
    let cov_r_2 = scene_skin::apply_skin(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
