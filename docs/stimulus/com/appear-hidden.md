页面切到后台（visibilitychange → hidden）时，向 url value 指定的地址 POST 一次埋点，常用于「离开页面」统计。

```erb
<div data-controller="appear-hidden" data-appear-hidden-url-value="/stats/leave"></div>
```

继承自 BaseController 的 post()，响应按 turbo-stream 处理；无 url value 时 connect 直接返回。