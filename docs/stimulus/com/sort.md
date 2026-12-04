sortable 的第二个注册名（同一个 SortableController）：项目里在嵌套列表上用 data-controller="sort"，与外层 sortable 分开挂载，避免父子列表共用一个排序实例。

```erb
<div data-controller="sort" class="pl-4">
  <div data-id="9" data-url="/tasks/9/position"><span class="is-drawable">⠿</span>子任务</div>
</div>
```

com.js 里把 ./com/sortable 注册了两次：sortable 与 sort，行为完全一致。
