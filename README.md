# k-device-printer

K1137 · 打印队列 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

打印队列提交器，校验打印机在线、纸张余量足以覆盖总页数（页数*份数）与队列上限。

## 架构与安装

根门面 [`device_printer.k`](device_printer.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_printer;`：

```sh
k add kense-labs/k-device-printer --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_printer.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：打印机在线态、纸张余量与作业页数/份数共 36 组打印提交校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
