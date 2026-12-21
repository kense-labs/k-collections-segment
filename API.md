# 线段树接口草案

建议导入名为 `collections_segment`。以下为讨论用伪签名，未承诺 K ABI。

```text
build_from(st: SegmentTree&, vals: const i64[:]) -> i64
update_point(st: SegmentTree&, idx: i64, val: i64) -> i64
add_point(st: SegmentTree&, idx: i64, delta: i64) -> i64
get_point(st: SegmentTree&, idx: i64, out: i64&) -> i64
range_max(st: SegmentTree&, left: i64, right: i64, out: i64&) -> i64
total_max(st: SegmentTree&, out: i64&) -> i64
clear(st: SegmentTree&)
segment_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「为线段树构造最小有效元素序列与操作，调用 range_max。对照组覆盖空集、重复键与相同哈希」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
