import std;
import test_shrink from "..";

fn main() {
    let r = test_shrink::shrink_case(100, 17, 16);
    assert(r.ok && r.minimal == 17 && r.steps > 0 && r.steps <= 16);

    let e = test_shrink::shrink_case(5, 17, 16);
    assert(!e.ok && e.rc == 2);
    assert(test_shrink::shrink_diagnostic(e.rc) == "initial_sample_does_not_fail");
    assert(test_shrink::shrink_diagnostic(99) == "unknown_error");
    let e1 = test_shrink::shrink_case(10, 5, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
