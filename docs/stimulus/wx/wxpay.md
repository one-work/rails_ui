微信支付：connect 用 options value（appid / timestamp / noncestr / signature）执行 wx.config，auto value 为真时等待 WeixinJSBridgeReady 并调用 getBrandWCPayRequest 拉起支付。

```erb
<div data-controller="wxpay" data-wxpay-options-value='{"appid":"...","timestamp":"..."}'
       data-wxpay-params-value='{"package":"prepay_id=..."}' data-wxpay-auto-value="true"></div>
```

支付页使用 wxpay.css（只含 .number_keyboard）；示例用结构示意，切勿在文档站真实拉起支付。
