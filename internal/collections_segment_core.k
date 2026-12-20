namespace collections_segment_core;
import std;

fn max_i64(a: i64, b: i64) -> i64 {
    return if a > b { a } else { b };
}

fn seg_update(tree: i64[64]&, n: i64, idx: i64, val: i64) {
    var p = idx + n;
    tree[p] = val;
    p /= 2;
    while p >= 1 {
        tree[p] = max_i64(tree[2 * p], tree[2 * p + 1]);
        p /= 2;
    }
}

fn seg_query(tree: i64[64], n: i64, left: i64, right: i64) -> i64 {
    var l = left + n;
    var r = right + n;
    var best = tree[l];
    while l <= r {
        if (l & 1) == 1 {
            best = max_i64(best, tree[l]);
            l += 1;
        }
        if (r & 1) == 0 {
            best = max_i64(best, tree[r]);
            r -= 1;
        }
        l /= 2;
        r /= 2;
    }
    return best;
}
