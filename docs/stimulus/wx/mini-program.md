微信小程序跳转：继承 ProgramController，getUrl() 把 data value 拼成查询串；connect 在小程序环境且 direct value 时直接跳转，link() 判断环境后调用 navTo()，支持 reLaunch（launch value）与隐藏 / 显示 show、hidden targets。

```erb
<a data-controller="mini-program" data-mini-program-url-value="/pages/detail/index"
       data-mini-program-data-value='{"id":12}' data-mini-program-hide-value="true"
       data-action="click->mini-program#link">在小程序中打开</a>
```

只在微信 / 小程序 WebView 内生效，依赖 window.wx 与 __wxjs_environment；宿主需引入 wechat.js。示例用结构示意。
