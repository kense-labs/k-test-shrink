import std;
import test_shrink from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let inits: i64[4] = [-1, 4, 15, 31];
    let thrs:  i64[3] = [0, 5, 16];
    for ii in 0..4 {
        for ti in 0..3 {
            for ms_i in 0..2 {
                let init = inits[ii];
                let thr = thrs[ti];
                let ms = if ms_i == 0 { 0 } else { 10 };
                let exp = init >= 0 && ms > 0 && init >= thr;
                let r = test_shrink::shrink_case(init, thr, ms);
                let post = if exp {
                    r.rc == 0 && r.minimal == thr && r.steps <= ms
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
