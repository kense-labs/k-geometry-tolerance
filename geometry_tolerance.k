namespace geometry_tolerance;

import std;
import .internal.geometry_tolerance_core;

struct ToleranceCheck {
    ok:        bool = false,
    rc:        i64  = 0,
    in_spec:   bool = false,
    deviation: i64  = 0,
    margin:    i64  = 0,
}

inline fn tolerance_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "inverted_tolerance_band";
}

inline fn within_tolerance(nominal: i64, lower_dev: i64, upper_dev: i64, actual: i64) -> ToleranceCheck {
    if lower_dev > upper_dev {
        return ToleranceCheck { ok: false, rc: 1, .. };
    }
    let lo = nominal + lower_dev;
    let hi = nominal + upper_dev;
    let in_band = actual >= lo && actual <= hi;
    return ToleranceCheck {
        ok:        true,
        rc:        0,
        in_spec:   in_band,
        deviation: actual - nominal,
        margin:    geometry_tolerance_core::clamp_margin(actual, lo, hi),
    };
}
