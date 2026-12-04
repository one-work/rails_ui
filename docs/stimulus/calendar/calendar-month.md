FullCalendar 月视图：用 dayGridPlugin 渲染 dayGridMonth，eventSources 由 url value（默认 /events）与 urls value 组成，事件上的 img 扩展属性会作为背景图。

```erb
<div data-controller="calendar-month"
       data-calendar-month-url-value="/events/summary"
       data-calendar-month-urls-value='["/holidays"]'></div>
```

stimulus/calendar.js 只负责注册，但主项目 app/javascript 下没有 calendar.js 入口，也没有任何 layout 引入它；宿主应用需新增 import "rails_ui/stimulus/calendar" 并在页面引入。示例用结构示意。
