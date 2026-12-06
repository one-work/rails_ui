# frozen_string_literal: true

# Action Cable 组件 channels 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/channels。
module Ui
  class Stimulus::ChannelsController < Stimulus::BaseController
    # log-channel：订阅 Com::LogChannel（room=room），收到消息时往挂载元素追加一个 <p> 并滚动到底部，用于实时日志输出
    def log_channel; end
    # notice-channel：订阅 Notice::ReceiverChannel，收到消息时用 Turbo.renderStreamMessage 渲染 turbo-stream，并给 #notice_show 加 .color-danger 提示有新通知
    def notice_channel; end
    # session-channel：微信扫码登录：订阅 Wechat::SessionChannel（state 取自 URL 参数），收到二维码 data_url 时更新 #login_qrcode 并重置 #login_count_down 倒计时
    def session_channel; end
    # session-init-channel：扫码登录初始化：用 url value（跨域 AUTH_HOST）或默认 consumer 建立连接，订阅 Wechat::SessionInitChannel 并带上 URL 里的 state
    def session_init_channel; end
    # session-login-channel：扫码登录完成：订阅 Wechat::SessionLoginChannel，收到含 url 的消息后 Turbo.visit 跳转到登录后的页面（默认 /）
    def session_login_channel; end
    # done：后台任务完成通知：订阅 Datum::DoneChannel，收到消息时把 data 交给 Turbo.renderStreamMessage，常用于刷新进度条或任务列表
    def done; end
  end
end
