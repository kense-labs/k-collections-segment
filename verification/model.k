import std;
import collections_segment from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let arr: i64[5] = [-4, 12, 3, 19, -1];
    var st = collections_segment::SegmentTree { n: 5, .. };
    for i in 5 { let _ = collections_segment::update_point(st, i, arr[i]); }
    var k: i64 = 0;
    for l in -1..6 {
        for r in 0..6 {
            let want = l >= 0 && l <= r && r < 5;
            var got: i64 = 0;
            let rc = collections_segment::range_max(st, l, r, got);
            var ok = true;
            if want {
                var ref_m = arr[l];
                for i in l..r + 1 {
                    if arr[i] > ref_m { ref_m = arr[i]; }
                }
                if rc != 0 || got != ref_m { ok = false; }
            } else {
                if rc == 0 || got != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
