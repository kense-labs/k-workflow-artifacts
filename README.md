# k-workflow-artifacts

K0948 · 制品服务接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CI 制品发布校验器，校验制品名安全字符（禁含 / \ ..）、保留天数（1..90）与单制品大小上限。

## 架构与安装

根门面 [`workflow_artifacts.k`](workflow_artifacts.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_artifacts;`：

```sh
k add kense-labs/k-workflow-artifacts --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_artifacts.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：制品名安全性、保留天数与体积上限共 32 组发布验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
