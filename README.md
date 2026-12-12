# k-json-stream

K 语言的流式读取库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

从内存字节流逐个消费空白分隔的 JSON 值，保留原文。非法或不完整时游标不前进。

## 使用

```k
import json_stream from "kense-labs/k-json-stream@main";
```

[实际接口](json_stream.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 到 31 的整数，合法空白与非法粘连后缀。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
