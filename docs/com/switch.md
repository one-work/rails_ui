显隐切换：toggle() 给所有 src targets 切换 .display-none，适合一对「列表 / 详情」或「编辑 / 预览」区域。

```erb
<nav data-controller="switch" class="level box is-narrow">
  <button data-action="click->switch#toggle">切换</button>
  <div data-switch-target="src" class="display-none">隐藏区域</div>
</nav>
```
