微信扫码登录：订阅 Wechat::SessionChannel（state 取自 URL 参数），收到二维码 data_url 时更新 #login_qrcode 并重置 #login_count_down 倒计时。

```erb
<%= image_tag svg_data_url('placeholder.svg'), data: { controller: 'session-channel' }, id: 'login_qrcode' %>
```

依赖 URL 的 state 参数、count-down controller 与服务端 Wechat::SessionChannel；示例用结构示意。
