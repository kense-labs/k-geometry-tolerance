import std;
import geometry_tolerance from "..";

fn main() {
    let t = geometry_tolerance::within_tolerance(1000, -5, 10, 1010);
    assert(t.ok && t.in_spec && t.deviation == 10 && t.margin == 0);

    let out = geometry_tolerance::within_tolerance(1000, -5, 10, 1011);
    assert(out.ok && !out.in_spec && out.margin == -1);

    let bad = geometry_tolerance::within_tolerance(1000, 10, -5, 1000);
    assert(!bad.ok && bad.rc == 1);
    assert(geometry_tolerance::tolerance_diagnostic(bad.rc) == "inverted_tolerance_band");
    print("E2E OK");
}
