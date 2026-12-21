# 有限域契约验证

- 实现提交 `c0129832b05b7d1ae3dc20b795acce3aebc7dcaa`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为VirtIO 分离式虚队列（split virtqueue）描述符校验器，强制队列容量为 2 的幂（2..1024）、描述符索引不越界与缓冲区长度非零。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 5 个，为假的有 25 个。
- 输入边界为队列大小（含非 2 幂与越界）、描述符索引与缓冲区长度共 32 组队列校验。
- 契约文件 SHA-256 为 `b3d15176bdae025aef1f80a36a3f4860ebe7d0f6384a1b072abff59218dc761d`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !cloud_virtio_core::is_pow2(qsize) || qsize < 2 || qsize > 1024 {` 改为 `    if qsize < 2 || qsize > 1024 {` 后，第 13 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
