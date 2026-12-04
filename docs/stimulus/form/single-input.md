底部单行表单：input target 连接时去掉 id、设置 enterKeyHint=done，回车或失焦且值有变化时自动提交；select target 点击即提交。

```erb
<form data-controller="single-input" class="fixed-grid has-2-cols">
  <input data-single-input-target="input" name="remark">
  <select data-single-input-target="select" name="state"></select>
</form>
```

connect 即绑定自动提交，需要真实接口；示例用结构示意。
