connect 时用 options value 初始化 WwLogin（默认 id=wx_reg、lang=zh），disconnect 时销毁。

```erb
<div data-controller="qy-login" data-qy-login-options-value='{"appid":"...","agentid":"..."}' id="wx_reg"></div>
```

依赖 window.WwLogin（企业微信登录 SDK），普通页面挂载会报错，示例用结构示意。
