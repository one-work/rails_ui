订阅 Notice::ReceiverChannel，收到消息时用 Turbo.renderStreamMessage 渲染 turbo-stream，并给 #notice_show 加 .color-danger 提示有新通知。

```erb
<nav data-controller="notice-channel" data-turbo-frame="main">
  <a id="notice_show">通知</a>
</nav>
```

需要 #notice_show 元素与服务端 Notice::ReceiverChannel；示例用结构示意。
