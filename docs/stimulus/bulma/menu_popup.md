侧栏二级弹出菜单：鼠标移入 / 移出打开关闭 .is-active，并按弹出层实际高度决定向上还是向下展开；aimTargetConnected 用 ResizeObserver 把弹出层贴到父级右边缘。

```erb
<div data-controller="menu-popup" class="dropdown pop-right">
  <div class="dropdown-trigger" data-menu-popup-target="trigger">一级菜单</div>
  <div class="dropdown-menu" data-menu-popup-target="aim"><div class="dropdown-content">…</div></div>
</div>
```

.dropdown.pop-right 来自 bulma/components/dropdown_ext.scss；open() 会向上追溯三层父元素取 scrollTop，挂在 menu-list > li 下最稳妥。
