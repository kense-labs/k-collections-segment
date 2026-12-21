namespace collections_segment;
import std;
import .internal.collections_segment_core;

struct SegmentTree {
    n:    i64     = 8,
    tree: i64[64] = [0; 64],
}

inline fn segment_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "segment index or range out of bounds";
}

inline fn update_point(st: SegmentTree&, idx: i64, val: i64) -> i64 {
    if st.n < 1 || st.n > 32 || idx < 0 || idx >= st.n {
        return 1;
    }
    collections_segment_core::seg_update(st.tree, st.n, idx, val);
    return 0;
}

inline fn range_max(st: SegmentTree&, left: i64, right: i64, out: i64&) -> i64 {
    out = 0;
    if st.n < 1 || st.n > 32 { return 1; }
    if left < 0 || right < left || right >= st.n {
        return 1;
    }
    out = collections_segment_core::seg_query(st.tree, st.n, left, right);
    return 0;
}

inline fn build_from(st: SegmentTree&, vals: const i64[:]) -> i64 {
    if vals.len < 1 || vals.len > 32 { return 1; }
    let n = vals.len;
    st.n = n;
    for i in n {
        st.tree[(n + i) & 63] = vals[i];
    }
    var p = n - 1;
    while p >= 1 {
        let lp = p << 1;
        st.tree[p & 63] = collections_segment_core::max_i64(st.tree[lp & 63], st.tree[(lp | 1) & 63]);
        p -= 1;
    }
    return 0;
}

inline fn get_point(st: SegmentTree&, idx: i64, out: i64&) -> i64 {
    out = 0;
    if st.n < 1 || st.n > 32 || idx < 0 || idx >= st.n { return 1; }
    out = st.tree[(idx + st.n) & 63];
    return 0;
}

inline fn add_point(st: SegmentTree&, idx: i64, delta: i64) -> i64 {
    if st.n < 1 || st.n > 32 || idx < 0 || idx >= st.n { return 1; }
    let cur = st.tree[(idx + st.n) & 63];
    collections_segment_core::seg_update(st.tree, st.n, idx, cur + delta);
    return 0;
}

inline fn total_max(st: SegmentTree&, out: i64&) -> i64 {
    out = 0;
    if st.n < 1 || st.n > 32 { return 1; }
    out = st.tree[1];
    return 0;
}

inline fn clear(st: SegmentTree&) {
    let lim = if st.n < 0 { 0 } else if st.n > 32 { 32 } else { st.n };
    for i in 1..(lim * 2) {
        st.tree[i & 63] = 0;
    }
}
