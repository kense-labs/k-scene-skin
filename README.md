# k-scene-skin

K1490 · 蒙皮计算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 线性混合蒙皮(LBS)权重校验与加权变换器，强制双骨骼权重非负且归一化之和为 1000，防止越界骨骼索引。

## 架构与安装

根门面 [`scene_skin.k`](scene_skin.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_skin;`：

```sh
k add kense-labs/k-scene-skin --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_skin.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：权重和(900/1000/1100)、负权重与骨骼索引边界共 24 组蒙皮验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
