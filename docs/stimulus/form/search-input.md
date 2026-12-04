搜索框即时提交：input target 输入时按 url value 用 POST 发给后端（turbo-stream），没有 url 时直接 requestSubmit；中文输入法用 compositionstart/compositionend 避免拼音过程触发请求；cancel / checkBlank 处理空值与提交按钮状态。

```erb
<div data-controller="search-input" data-search-input-url-value="/search">
  <input data-search-input-target="input" name="q">
  <button data-search-input-target="submit">搜索</button>
</div>
```

有 url value 时每次输入都会 POST；示例用结构示意避免持续请求。
