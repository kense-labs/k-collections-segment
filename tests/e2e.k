import std;
import collections_segment from "..";

fn main() {
    var st = collections_segment::SegmentTree { n: 5, .. };
    let init: i64[5] = [3, -2, 9, 4, 7];
    for i in 5 { assert(collections_segment::update_point(st, i, init[i]) == 0); }
    var m: i64 = 0;
    // 01: full, partial, and single-element queries
    assert(collections_segment::range_max(st, 0, 4, m) == 0 && m == 9);
    assert(collections_segment::range_max(st, 3, 4, m) == 0 && m == 7);
    assert(collections_segment::range_max(st, 1, 1, m) == 0 && m == -2);

    // 02: inverted range diagnostic
    let rc_inv = collections_segment::range_max(st, 3, 1, m);
    assert(rc_inv == 1 && collections_segment::segment_diagnostic(rc_inv) == "segment index or range out of bounds");

    // 03: point update reflects immediately
    assert(collections_segment::update_point(st, 1, 42) == 0);
    assert(collections_segment::range_max(st, 0, 2, m) == 0 && m == 42);

    // 04: invalid update_point index & ok diagnostic
    assert(collections_segment::update_point(st, -1, 1) == 1);
    assert(collections_segment::segment_diagnostic(0) == "ok");
    // 05: build_from, get_point, add_point, total_max, clear
    var st2 = collections_segment::SegmentTree { .. };
    assert(collections_segment::build_from(st2, init[..]) == 0 && st2.n == 5);
    assert(collections_segment::get_point(st2, 2, m) == 0 && m == 9);
    assert(collections_segment::total_max(st2, m) == 0 && m == 9);
    assert(collections_segment::add_point(st2, 4, 10) == 0 && collections_segment::total_max(st2, m) == 0 && m == 17);
    collections_segment::clear(st2);
    assert(collections_segment::total_max(st2, m) == 0 && m == 0);
    print("E2E OK");
}
