把子元素在 load 事件后追加到 document.head：用于 turbo-frame 里返回的 <script>/<link> 等资源节点，让它们在 Turbo 渲染后真正进入 head。

```erb
<div data-controller="frame-append">
  <script src="/extra.js"></script>
</div>
```

load 事件后会把子节点移动到 head，示例用结构示意避免移动文档节点。
