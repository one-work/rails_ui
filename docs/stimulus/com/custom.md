自定义组件表单：勾选时把 component value 写入隐藏字段并自动提交表单；tip() 给禁用项标红，submit() 提交所在表单。

```erb
<div data-controller="custom" data-custom-component-value="banner" class="grid gap-2 as-actions">
  <input type="checkbox" data-action="change->custom#toggle">
  <span data-custom-target="tip">提示</span>
</div>
```

toggle() 会调用 form.requestSubmit()，需要真实的 form 与 component_id 字段；缺少 form 时点击会报错，示例用结构示意。
