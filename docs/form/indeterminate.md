半选状态：connect 时若 partial value 为真，把挂载的复选框设为 indeterminate，用于「部分选中」的全选框。

```erb
<input type="checkbox" data-controller="indeterminate" data-indeterminate-partial-value="true">
```
