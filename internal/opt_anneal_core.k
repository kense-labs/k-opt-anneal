namespace opt_anneal_core;

import std;

inline fn energy(x: f64, target: f64) -> f64 {
    let d = x - target;
    return d * d;
}

inline fn lcg_u(state: i64&) -> f64 {
    state = (state * 1103515245 + 12345) & 2147483647;
    return (state * 1.0) * 4.656612873077392578125e-10;
}
