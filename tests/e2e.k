import std;
import test_shrink from "..";

fn main() {
    let r = test_shrink::shrink_case(100, 17, 16);
    assert(r.ok && r.minimal == 17 && r.steps > 0 && r.steps <= 16);

    let e = test_shrink::shrink_case(5, 17, 16);
    assert(!e.ok && e.rc == 2);
    assert(test_shrink::shrink_diagnostic(e.rc) == "initial_sample_does_not_fail");
    print("E2E OK");
}
