极简上报组件：report() 调用继承来的 post(url value)，把当前操作作为一次 turbo-stream 请求发给服务端。

```erb
<button data-controller="report" data-report-url-value="/stats/report" data-action="click->report#report">上报</button>
```

需要服务端提供接收 url；示例用结构示意。