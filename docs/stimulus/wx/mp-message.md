小程序消息回传：连接时若处于小程序环境，用 wx.miniProgram.postMessage 把 data value 传回小程序（例如分享参数、下单结果）。

```erb
<div data-controller="mp-message" data-mp-message-data-value='{"type":"share","id":1}'></div>
```

非小程序环境 connect 直接跳过；示例用结构示意。
