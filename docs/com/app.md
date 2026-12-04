挂在 <body> 上的全局容器：连接时把 URL 里的 auth_token 参数从地址栏移除（避免令牌残留在历史记录里）。文档站布局已经默认挂载。

```erb
<body data-controller="app"> … </body>
```

这是布局级组件，示例页不再重复挂载；下面只展示它在布局中的用法。