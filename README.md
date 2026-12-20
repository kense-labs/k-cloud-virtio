# k-cloud-virtio

K0994 · 虚拟设备描述 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

VirtIO 分离式虚队列（split virtqueue）描述符校验器，强制队列容量为 2 的幂（2..1024）、描述符索引不越界与缓冲区长度非零。

## 架构与安装

根门面 [`cloud_virtio.k`](cloud_virtio.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cloud_virtio;`：

```sh
k add kense-labs/k-cloud-virtio --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cloud_virtio.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：队列大小（含非 2 幂与越界）、描述符索引与缓冲区长度共 32 组队列校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
