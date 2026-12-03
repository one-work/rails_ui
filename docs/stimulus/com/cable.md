连接时调用 consumer.connection.reopen()，强制重连 Action Cable；
常与 visit 组合使用，避免扫码登录后长连接仍属于旧会话。

```erb
<div data-controller="visit cable" data-visit-url-value="/home"></div>
```
