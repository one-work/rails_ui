订阅 Com::LogChannel（room=room），收到消息时往挂载元素追加一个 <p> 并滚动到底部，用于实时日志输出。

```erb
<div data-controller="log-channel" class="box" style="height:160px;overflow:auto"></div>
```

频道名固定 Com::LogChannel、room=room，依赖服务端 Action Cable；示例用结构示意。
