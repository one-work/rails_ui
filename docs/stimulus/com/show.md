悬停显示操作项：connect 给元素绑定 mouseenter / mouseleave，切换 item targets 的 .visibility-hidden；toggle() 还可根据 checkbox 联动 check / hidden targets 与同名字段的禁用状态。

```erb
<tr data-controller="show">
   <span data-show-target="item" class="visibility-hidden">编辑</span>
</tr>
```

项目里常与 tree / tr-actions 组合：data-controller="tree show tr-actions"。