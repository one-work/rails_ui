与 appear-hidden 相同的实现：页面切到后台时向 url value POST 一次。文件存在于 com 目录，但 com.js 没有注册它（注册的是 appear-hidden / appear-visible），因此写 data-controller="appear" 不会生效。

```erb
<div data-controller="appear" data-appear-url-value="/stats/leave"></div>
```

源码 com/appear.js 与 com/appear-hidden.js 内容完全一致；属于历史遗留文件。
