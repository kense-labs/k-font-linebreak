# k-font-linebreak

K1287 · 换行机会计算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UAX #14 文本换行机会计算器，识别空格、连字符与强制换行符并统计软/硬断点数量。

## 架构与安装

根门面 [`font_linebreak.k`](font_linebreak.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import font_linebreak;`：

```sh
k add kense-labs/k-font-linebreak --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](font_linebreak.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：含空格、连字符与硬换行符的文本串共 32 组断行机会验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
