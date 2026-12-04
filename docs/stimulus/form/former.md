提交别处的表单：submit() 用 id value 找到指定 form，把它的 FormData POST 到 BaseController 的 url value（按 turbo-stream 响应处理）。

```erb
<button data-controller="former" data-former-id-value="search_form" data-former-url-value="/search"
          data-action="click->former#submit">提交另一个表单</button>
```

需要 formPost 的目标接口；示例用结构示意。
