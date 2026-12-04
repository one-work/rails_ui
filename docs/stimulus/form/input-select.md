点选即提交：select() 把 data-value 写入 input target 并立即 requestSubmit() 所在表单，常配合 .panel 构成的候选列表使用。

```erb
<div data-controller="input-select" class="panel is-border">
  <input type="hidden" data-input-select-target="input" name="enum">
  <a data-value="draft" data-action="click->input-select#select">草稿</a>
</div>
```

select() 会 requestSubmit()，需要真实 form；示例用结构示意。
