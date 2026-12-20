# k-integration-linear

K0585 · 任务跟踪客户端 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Linear 任务跟踪 Relay 游标分页客户端：校验每页数量 1..100、空页/末页游标推进及 429 限流退避。

## 架构与安装

根门面 [`integration_linear.k`](integration_linear.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_linear;`：

```sh
k add kense-labs/k-integration-linear --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_linear.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：页大小边界 0..101、当前页偏移、总数、末页检测与 429 限流状态组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
