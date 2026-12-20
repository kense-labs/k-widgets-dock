# k-widgets-dock

K1235 · 停靠面板 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

四向停靠面板布局分配器，从工作区扣减停靠边区域并保证中心主视图保留最小可用尺寸。

## 架构与安装

根门面 [`widgets_dock.k`](widgets_dock.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import widgets_dock;`：

```sh
k add kense-labs/k-widgets-dock --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](widgets_dock.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：停靠方位（左/右/顶/底）、面板尺寸与最小中心区约束共 48 组停靠验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
