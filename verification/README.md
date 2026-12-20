# 有限域契约验证

- 实现提交 `0e2683778ac3ff5ab36c6b0f803623f2a98c748f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为CI 制品发布校验器，校验制品名安全字符（禁含 / \ ..）、保留天数（1..90）与单制品大小上限。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 2 个，为假的有 34 个。
- 输入边界为制品名安全性、保留天数与体积上限共 32 组发布验证。
- 契约文件 SHA-256 为 `2577445c9565dc4c662ad2056a48c0ca3d60ae4e21e7b3ea9ce7d032f832ce72`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if retention_days < 1 || retention_days > 90 {` 改为 `    if retention_days < 0 || retention_days > 90 {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
