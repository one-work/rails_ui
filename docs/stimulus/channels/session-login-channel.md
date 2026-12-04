扫码登录完成：订阅 Wechat::SessionLoginChannel，收到含 url 的消息后 Turbo.visit 跳转到登录后的页面（默认 /）。

```erb
<img data-controller="session-login-channel" id="login_qrcode" src="qrcode.png">
```

与 session-channel 用在同一个二维码元素上，收到消息即跳转；示例用结构示意。
