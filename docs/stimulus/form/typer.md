远端自动补全：input target 输入时把值 POST 给 url value（turbo-stream 返回候选列表），中文输入法结束后再触发；choose() 把候选项的 data-id / data-name 写回 value / input target 并清空候选区。

```erb
<div data-controller="typer" data-typer-url-value="/users/search" class="panel">
  <input data-typer-target="input" name="q">
  <input type="hidden" data-typer-target="value" name="user_id">
  <div data-typer-target="content"></div>
</div>
```

候选项由服务端 turbo-stream 渲染到 content target；示例用结构示意。
