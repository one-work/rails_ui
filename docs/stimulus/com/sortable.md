拖拽排序：用 SortableJS 初始化，handle value 指定拖拽把手（默认 .is-drawable）；拖动结束后把 old_index / new_index 以及相邻元素的 id 组成 JSON，PATCH 到子项 data-url 指定的地址。

```erb
<div data-controller="sortable">
  <div data-id="1" data-url="/tasks/1/position"><span class="is-drawable">⠿</span>任务一</div>
</div>
```

.is-drawable 来自 bulma/helpers/drawable_ext.scss，拖拽占位样式是 bulma/expand/sortable.scss 的 .sortable-ghost。真实环境请给子项 data-url，否则拖动结束的 PATCH 会失败。
