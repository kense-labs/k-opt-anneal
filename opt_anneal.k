namespace opt_anneal;

import std;
import math;
import .internal.opt_anneal_core;

struct AnnealResult {
    ok:          bool = false,
    rc:          i64  = 0,
    best_x:      f64  = 0.0,
    best_energy: f64  = 0.0,
    final_temp:  f64  = 0.0,
}

inline fn anneal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid temperature, cooling factor (0,1), or steps";
}

inline fn anneal(x0: f64, target: f64, t0: f64, cool: f64, steps: i64, seed: i64) -> AnnealResult {
    if t0 <= 0.0 || cool <= 0.0 || cool >= 1.0 || steps < 10 {
        return AnnealResult { ok: false, rc: 1, .. };
    }
    var st = if seed <= 0 { 1 } else { seed & 2147483647 };
    var cur_x = x0;
    var cur_e = opt_anneal_core::energy(cur_x, target);
    var best_x = cur_x;
    var best_e = cur_e;
    var temp = t0;
    for i in 0..steps {
        let delta_x = (opt_anneal_core::lcg_u(st) * 2.0 - 1.0) * (0.5 + temp * 0.2);
        let cand_x = cur_x + delta_x;
        let cand_e = opt_anneal_core::energy(cand_x, target);
        let u = opt_anneal_core::lcg_u(st);
        if cand_e <= cur_e || (u > 0.0 && log(u) < -(cand_e - cur_e) / temp) {
            cur_x = cand_x;
            cur_e = cand_e;
            if cur_e < best_e {
                best_e = cur_e;
                best_x = cur_x;
            }
        }
        temp *= cool;
        if temp < 1.0e-6 { temp = 1.0e-6; }
    }
    return AnnealResult { ok: true, rc: 0, best_x: best_x, best_energy: best_e, final_temp: temp };
}
