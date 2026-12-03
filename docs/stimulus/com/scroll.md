保留滚动位置：preserve() 记录最近一个 scrollTop > 0 的容器，等 turbo:render 后把新容器滚回原位置，避免 Turbo 渲染后跳回顶部。

```erb
<div id="list" data-controller="scroll" data-action="click->scroll#preserve" style="overflow:auto">…</div>
```
