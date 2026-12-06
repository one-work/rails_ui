# frozen_string_literal: true

# Turbo 组件 turbo 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/turbo。
module Ui
  class Stimulus::TurboController < Stimulus::BaseController
    # frame-append：把子元素在 load 事件后追加到 document.head：用于 turbo-frame 里返回的 <script>/<link> 等资源节点，让它们在 Turbo 渲染后真正进入 head
    def frame_append; end
    # frame-update：空的占位 controller：源码只有 class 定义，供 turbo-stream 响应里挂 data-controller 做节点标记 / 后续扩展，当前没有任何行为
    def frame_update; end
  end
end
