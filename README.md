# k-wasm-adapter

K1056 · 组件适配器生成 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WASM 组件规范 ABI 适配器生成器，按扁平参数上限（MAX_FLAT_PARAMS=16）与 realloc 需求规划提升/降级策略。

## 架构与安装

根门面 [`wasm_adapter.k`](wasm_adapter.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_adapter;`：

```sh
k add kense-labs/k-wasm-adapter --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_adapter.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：扁平参数个数 0..20、是否含线性内存参数与是否提供 cabi_realloc 共 40 组适配器规划。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
