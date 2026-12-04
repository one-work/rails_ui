筛选表单增强（继承 search-input）：submit() 提交前清掉同名的旧隐藏字段，submitButton() 只保留 data-item 列出的字段，confirm() 在两个日期都填好时自动提交日期区间筛选。

```erb
<div data-controller="filter-input" class="field-body">
  <input data-filter-input-target="input" name="created_at-gte" type="datetime-local">
  <input data-filter-input-target="input" name="created_at-lte" type="datetime-local">
  <button data-filter-input-target="submit">确定</button>
</div>
```

继承自 search-input，connect 会为 input target 绑定输入即提交，需要真实筛选接口；示例用结构示意。
