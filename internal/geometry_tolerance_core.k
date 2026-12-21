namespace geometry_tolerance_core;

import std;

inline fn clamp_margin(actual: i64, lo: i64, hi: i64) -> i64 {
    let m_lo = actual - lo;
    let m_hi = hi - actual;
    return if m_lo < m_hi { m_lo } else { m_hi };
}
