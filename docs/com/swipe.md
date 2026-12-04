侧滑操作条：继承 TouchController，横向手势改变 open target 的宽度并平移整个元素，露出右侧操作区（微信式左滑删除）。

```erb
<div class="media" data-controller="swipe" data-action="touchmove->swipe#move touchstart->swipe#start">
  <div data-swipe-target="open" class="button is-danger">删除</div>
</div>
```

依赖触摸事件（targetTouches），桌面鼠标无法触发，示例用结构示意。
