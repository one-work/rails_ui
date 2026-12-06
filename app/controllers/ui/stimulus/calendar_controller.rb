# 日历组件 calendar 组件文档与示例。
module Ui
  class Stimulus::CalendarController < Stimulus::BaseController
    # calendar-month：FullCalendar 月视图：用 dayGridPlugin 渲染 dayGridMonth，eventSources 由 url value（默认 /events）与 urls value 组成，事件上的 img 扩展属性会作为背景图
    def calendar_month; end
  end
end
