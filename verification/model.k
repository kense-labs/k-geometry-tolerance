import std;
import geometry_tolerance from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let los:  const i64[2] = [-5, 15];
    let acts: const i64[8] = [994, 995, 1000, 1005, 1010, 1011, 990, 1020];
    for li in 0..2 {
        for ai in 0..8 {
            let exp = los[li] <= 10;
            let r = geometry_tolerance::within_tolerance(1000, los[li], 10, acts[ai]);
            let win = acts[ai] >= (1000 + los[li]) && acts[ai] <= 1010;
            let post = if exp { r.rc == 0 && r.in_spec == win && r.deviation == acts[ai] - 1000 } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
