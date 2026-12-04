最薄的一层：appear() 给 .dropdown 切换 .is-active，由 data-action 触发。项目里口语说的「dropdown 组件」注册名其实是 bulma-dropdown（dropdown 只是 Bulma 的 CSS 类名）。

```erb
<div data-controller="bulma-dropdown" class="dropdown">
  <div class="dropdown-trigger"><button data-action="click->bulma-dropdown#appear" class="button">菜单</button></div>
  <div class="dropdown-menu"><div class="dropdown-content"><a class="dropdown-item">选项</a></div></div>
</div>
```
