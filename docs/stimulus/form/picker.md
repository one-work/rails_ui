弹窗选值：confirmValue() 把 input value 写入 id value 指定的输入框，然后移除 modal outlet 元素；clear() 清掉指定节点之后的所有兄弟节点（级联选择器清空下级）。

```erb
<a data-controller="picker" data-picker-id-value="organ_id" data-picker-input-value="研发部"
     data-picker-modal-outlet="#modal" data-action="click->picker#confirmValue">选择</a>
```

依赖 Stimulus modal outlet（data-picker-modal-outlet）；示例用结构示意。
