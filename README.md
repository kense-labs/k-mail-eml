# k-mail-eml

K0525 · 原始邮件读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 5322 原始 .eml 邮件读取：按空行切分头部与正文（支持空正文）、校验必填 From/Date 头与头部条数上限。

## 架构与安装

根门面 [`mail_eml.k`](mail_eml.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mail_eml;`：

```sh
k add kense-labs/k-mail-eml --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](mail_eml.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：含正文与空正文邮件、缺失 From/Date 头、无头部语法及最大头数边界组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
