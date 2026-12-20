import std;
import scene_skin from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let w0s: i64[3] = [500, 600, 700];
    for wi in 0..3 {
        for b1_ok in 0..2 {
            for neg in 0..2 {
                let w0 = if neg == 1 { -100 } else { w0s[wi] };
                let w1: i64 = 400;
                let b1: i64 = if b1_ok == 1 { 1 } else { 4 };
                var v = scene_skin::SkinVertex { bone_count: 4, b0: 0, b1: b1, w0: w0, w1: w1, p0: 100, p1: 200 };
                let res = scene_skin::apply_skin(v);
                let exp = (b1_ok == 1) && (w0 >= 0) && (w0 + w1 == 1000);
                let post = if exp {
                    res.rc == 0 && res.pos == 140
                } else {
                    res.rc > 0 && res.pos == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
