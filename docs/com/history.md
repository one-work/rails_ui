Turbo 历史栈导航：direct() 按 sessionStorage 里记录的位置回退到指定 url；root() 回到本次 Turbo 会话的起点。

```erb
<button
  data-controller="history"
  data-history-url-value="/orders" 
  data-action="history#root"
>回到根页</button>
```

依赖 Turbo.session.history 与 history.state.turbo，示例用结构示意避免打断文档站浏览。
