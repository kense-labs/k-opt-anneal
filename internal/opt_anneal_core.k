namespace opt_anneal_core;

import std;

fn energy(x: f64, target: f64) -> f64 {
    let d = x - target;
    return d * d;
}

fn lcg_u(state: i64&) -> f64 {
    state = (state * 1103515245 + 12345) & 2147483647;
    return (state * 1.0) / 2147483648.0;
}
