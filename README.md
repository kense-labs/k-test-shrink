# k-test-shrink

K0851 · 反例缩减 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

反例最小化缩减器，基于有界二分搜索在给定失败阈值下将非负失败样本收敛至最小反例并记录缩减步数。

## 架构与安装

根门面 [`test_shrink.k`](test_shrink.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import test_shrink;`：

```sh
k add kense-labs/k-test-shrink --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](test_shrink.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始失败样本、失败临界阈值与最大缩减步数共 36 组收敛验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
