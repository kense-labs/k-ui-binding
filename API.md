# 数据双向绑定接口草案

建议导入名为 `ui_binding`。以下为讨论用伪签名，未承诺 K ABI。

```text
bind_value(input, options) -> Result
binding_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 视口与界面节点，首个夹具使用「为数据双向绑定构造最小有效视口与界面节点，调用 bind_value。对照组覆盖窄屏和双倍缩放下的嵌套组件」 |
| 成功 | 返回布局或交互状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。零尺寸区域不能产生非法坐标 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
