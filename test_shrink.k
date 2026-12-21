namespace test_shrink;

import std;
import .internal.test_shrink_core;

struct ShrinkResult {
    ok:      bool = false,
    rc:      i64  = 0,
    minimal: i64  = 0,
    steps:   i64  = 0,
}

inline fn shrink_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_shrink_bounds"; }
    if rc == 2 { return "initial_sample_does_not_fail"; }
    return "unknown_error";
}

inline fn shrink_case(initial: i64, fail_threshold: i64, max_steps: i64) -> ShrinkResult {
    if initial < 0 || fail_threshold < 0 || max_steps <= 0 {
        return ShrinkResult { ok: false, rc: 1, .. };
    }
    if initial < fail_threshold {
        return ShrinkResult { ok: false, rc: 2, .. };
    }
    var lo: i64 = 0;
    var hi = initial;
    var steps: i64 = 0;
    while lo < hi && steps < max_steps {
        let mid = test_shrink_core::midpoint(lo, hi);
        steps += 1;
        if mid >= fail_threshold {
            hi = mid;
        } else {
            lo = mid + 1;
        }
    }
    return ShrinkResult { ok: true, rc: 0, minimal: hi, steps: steps };
}
