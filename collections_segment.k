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
