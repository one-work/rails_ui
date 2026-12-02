# frozen_string_literal: true

# 日历组件 calendar 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/calendar。
module Ui
  class CalendarController < BaseController
    # calendar-month：FullCalendar 月视图：用 dayGridPlugin 渲染 dayGridMonth，eventSources 由 url value（默认 /events）与 urls value 组成，事件上的 img 扩展属性会作为背景图
    def calendar_month; end
  end
end
