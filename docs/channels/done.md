后台任务完成通知：订阅 Datum::DoneChannel，收到消息时把 data 交给 Turbo.renderStreamMessage，常用于刷新进度条或任务列表。

```erb
<progress data-controller="done" max="100" class="progress is-primary">15%</progress>
```

注册名是 done（不是 done-channel）；示例用结构示意避免建立无用长连接。
