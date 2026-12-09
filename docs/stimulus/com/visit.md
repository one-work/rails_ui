声明式跳转：connect 时按 values 组合执行——frame value 走 turbo-frame 的 modal.visit；method 非 GET 时发带 CSRF 的请求；later value 延时跳转；其余直接 Turbo.visit(url)。连接后移除自身节点。

```erb
<div data-controller="visit" data-visit-url-value="/orders/1"></div>
```

connect 即 Turbo.visit，文档页不能真的挂载，否则会被重定向；示例用结构示意。
