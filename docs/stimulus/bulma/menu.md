侧边菜单选中态：enter() 清掉所有 .menu-list 子项上的 .is-active，再给被点击的项加上。文档站左侧导航的外层就挂着 data-controller="menu"。

```erb
<div data-controller="menu" class="menu as-side">
  <ul class="menu-list"><li><a class="menu-item" data-action="click->menu#enter">菜单项</a></li></ul>
</div>
```

复用 .menu.as-side / .menu-item（bulma/components/menu_ext.scss）。
