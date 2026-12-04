扫码登录初始化：用 url value（跨域 AUTH_HOST）或默认 consumer 建立连接，订阅 Wechat::SessionInitChannel 并带上 URL 里的 state。

```erb
<a data-controller="session-init-channel" data-session-init-channel-url-value="wss://auth.example.com/cable"
     data-turbo-frame="main">扫码登录</a>
```

url value 用于连接另一台认证服务器的 Action Cable；示例用结构示意。
