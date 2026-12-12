# k-cache-bounded

K 语言的加权容量缓存库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

整数键值的加权 LRU，命中和更新移动到末尾，最多 128 项。

## 使用

```k
import cache_bounded from "kense-labs/k-cache-bounded@main";
```

[实际接口](cache_bounded.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为容量 1 到 8 与新权重 0 到 9，拒绝不驱逐。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
