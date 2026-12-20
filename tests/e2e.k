import std;
import math;
import opt_anneal from "..";

fn main() {
    let r = opt_anneal::anneal(0.0, 3.0, 5.0, 0.95, 200, 42);
    assert(r.ok && r.best_energy < 0.05 && r.final_temp < 5.0);

    let bad = opt_anneal::anneal(0.0, 3.0, 5.0, 1.0, 50, 42);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_anneal::anneal_diagnostic(bad.rc) == "invalid temperature, cooling factor (0,1), or steps");
    print("E2E OK");
}
