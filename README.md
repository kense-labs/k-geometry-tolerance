# k-geometry-tolerance

K1837 · 几何公差表示 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工程几何公差 (GD&T) 上下偏差检验，支持非对称双向公差带校验、偏差量与余量计算，拒绝非法公差带 (lower > upper)。

## 架构与安装

根门面 [`geometry_tolerance.k`](geometry_tolerance.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_tolerance;`：

```sh
k add kense-labs/k-geometry-tolerance --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_tolerance.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：公差带内/边界/超差实测值与倒置公差带共 24 组公差判定验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
