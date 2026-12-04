抖音小程序跳转：继承 ProgramController，direct value 时 connect 直接 navTo()，noticeUrl() 用 tt.miniProgram.postMessage 回传 url；跳转成功后切换 show / hidden target。

```erb
<a data-controller="douyin-program" data-douyin-program-url-value="/pages/detail/index"
       data-douyin-program-data-value='{"id":9}' data-action="click->douyin-program#navTo">打开抖音小程序</a>
```

依赖 window.tt（抖音小程序 JSSDK）与 douyin.js 入口；示例用结构示意。
