# 有限域契约验证

- 实现提交 `92864a9487f5069ea1f0e3c95300d3f45e7df0cc`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为WASM 组件规范 ABI 适配器生成器，按扁平参数上限（MAX_FLAT_PARAMS=16）与 realloc 需求规划提升/降级策略。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 13 个，为假的有 11 个。
- 输入边界为扁平参数个数 0..20、是否含线性内存参数与是否提供 cabi_realloc 共 40 组适配器规划。
- 契约文件 SHA-256 为 `4505b4db3790f6fb34afbedf2288729d07a3669f34e2568ceb7f482d23996e58`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let use_indirect = flat_params > 16;` 改为 `    let use_indirect = flat_params >= 16;` 后，第 12 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
