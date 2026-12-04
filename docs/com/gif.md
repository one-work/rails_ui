逐帧动画：按 duration value 定时切换到下一个兄弟元素（或用 data-next 指定），并把 controller 标识符补挂到下一个元素上，形成链式播放。

```erb
<div data-controller="gif" data-gif-duration-value="800">
  <div data-action="click->gif#showNext">第 1 帧</div><div class="display-none">第 2 帧</div>
</div>
```
innerShowNext 用 el.dataset.add("controller", ...) 给下一个兄弟元素补挂 controller 形成链式播放；最后一帧没有兄弟元素时会访问 null.style，因此文档站用结构示意，避免定时器改动页面其它节点。
