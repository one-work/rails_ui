连接时重载最近的 turbo-frame（若有 src），否则用 Turbo.replace 重新访问当前地址；常配合 turbo-stream 插入的占位节点使用。

```erb
<div data-controller="frame-reload"></div>
```
connect 即触发刷新，示例页用结构示意，避免无限刷新。
