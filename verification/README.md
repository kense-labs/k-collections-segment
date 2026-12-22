# 有限域契约验证

- 实现提交 `719cab7f0f81d7252c7a47af49cc6890b98227cb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为迭代式最大值线段树，支持单点更新与闭区间 [left, right] O(log n) 最大值查询，与朴素扫描模型严格一致。
- [独立判据及枚举](model.k) 生成 43 个观察值，期望为真的有 16 个，为假的有 27 个。
- 输入边界为长度 5 数组上枚举所有区间端点 left=-1..5 与 right=0..5，核对单点区间合法、非法区间拒绝与精确最大值。
- 契约文件 SHA-256 为 `36d7529eb44556d69ac4f6fc45b8d91f7db453c5d729792ec74e984750126eae`。

## 结果

```text
states: 85 generated, 43 distinct, 0 left on queue, depth 2
actions (times enabled): Done=42 Evaluate=42
VERDICT: PASS
states: 87 generated, 44 distinct, 0 left on queue, depth 2
actions (times enabled): Done=43 Evaluate=43
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if left < 0 || right < left || right >= st.n` 改为 `if left < 0 || right <= left || right >= st.n` 后，第 6 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
