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
    print("E2E OK");
}
