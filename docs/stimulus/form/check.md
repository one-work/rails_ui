批量勾选：all target 是全选复选框，toggleAll() 勾选/取消所有子项并同步提交表单里的 ids[] 隐藏字段；computeDisplay() 根据已选数量维护全选框的 indeterminate 与「已选择 N」文案。

```erb
<div id="batch" data-controller="check" data-check-container-value="batch">
  <input type="checkbox" data-check-target="all" value="item" data-action="change->check#toggleAll">
  <input type="checkbox" name="item[1]" value="1">
  <span id="check_total"></span>
</div>
```

all target 的 value 是子项 name 的前缀；挂载元素必须有 id。ids[] 会被追加到 form.button_to 里。
