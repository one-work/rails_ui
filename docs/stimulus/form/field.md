嵌套表单行：add() 克隆当前行、清空 label、把 name/id 里的 [index] 换成新的中间序号并插入下一行；remove() 在存在隐藏 id 字段时补一个 _destroy=1 再移除本行。

```erb
<div data-controller="field" data-field-index-value="0" class="field is-horizontal">
  <input name="items[0][name]">
  <button data-action="click->field#add">+</button>
  <button data-action="click->field#remove">-</button>
</div>
```
