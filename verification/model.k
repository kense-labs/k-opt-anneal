import std;
import opt_anneal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cools = [0.0, 0.9, 1.0, 1.1];
    let stps = [5, 40];
    for ci in 0..4 {
        let cool = cools[ci];
        for si in 0..2 {
            let st = stps[si];
            let res = opt_anneal::anneal(0.0, 2.0, 3.0, cool, st, 7);
            let expected = cool > 0.0 && cool < 1.0 && st >= 10;
            let post = if expected {
                res.rc == 0 && res.best_energy <= 4.0 && res.final_temp <= 3.0
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
