通用请求工具：cancel 重新访问当前地址、link / streamPost / streamFormPost 发 POST、stream / postInput 按输入发请求、submit 让 Turbo 允许渲染非重定向响应。

继承自 BaseController，请求统一用 @rails/request.js 并期望 turbo-stream 响应。
