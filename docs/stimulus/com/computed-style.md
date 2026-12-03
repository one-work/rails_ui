用 ResizeObserver 读取挂载元素的实际宽度，写进 aim target 的 style.left，用于让弹出层紧贴父级右边缘。

```erb
<div data-controller="computed-style" class="dropdown is-hoverable">
  <div data-computed-style-target="aim" class="dropdown-menu">…</div>
</div>
```