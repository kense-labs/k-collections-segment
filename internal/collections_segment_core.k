namespace collections_segment_core;
import std;

inline fn max_i64(a: i64, b: i64) -> i64 {
    return if a > b { a } else { b };
}

inline fn seg_update(tree: i64[64]&, n: i64, idx: i64, val: i64) {
    var p = idx + n;
    tree[p & 63] = val;
    p >>= 1;
    while p >= 1 {
        let lp = p << 1;
        tree[p & 63] = max_i64(tree[lp & 63], tree[(lp | 1) & 63]);
        p >>= 1;
    }
}

inline fn seg_query(tree: const i64[64]&, n: i64, left: i64, right: i64) -> i64 {
    var l = left + n;
    var r = right + n;
    var best = tree[l & 63];
    while l <= r {
        if (l & 1) == 1 {
            best = max_i64(best, tree[l & 63]);
            l += 1;
        }
        if (r & 1) == 0 {
            best = max_i64(best, tree[r & 63]);
            r -= 1;
        }
        l >>= 1;
        r >>= 1;
    }
    return best;
}
