# 有限域契约验证

- 实现提交 `e009bf81529b41e661b433c69a5d533f31c9247c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为四向停靠面板布局分配器，从工作区扣减停靠边区域并保证中心主视图保留最小可用尺寸。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 14 个，为假的有 26 个。
- 输入边界为停靠方位（左/右/顶/底）、面板尺寸与最小中心区约束共 48 组停靠验证。
- 契约文件 SHA-256 为 `c98e2b398c2ead9f4056b4093cec2dda6337bcb4bf81609012b605b5e0794e28`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if rem_w < min_center || rem_h < min_center {` 改为 `    if rem_w < 0 || rem_h < 0 {` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
