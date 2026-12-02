# frozen_string_literal: true

# 未注册组件 extra 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/extra。
module Ui
  class ExtraController < BaseController
    # appear：与 appear-hidden 相同的实现：页面切到后台时向 url value POST 一次
    def appear; end
    # marp：Marp 幻灯片播放器：从 url value 拉取 JSON（css / html / 备注），注入样式并把 slides 逐页渲染到 container target，支持 prev / next / 左右方向键与 highlight.js 代码高亮
    def marp; end
    # signature：手写签名（canvas）：意图是在 canvas 上按下/移动/抬起绘制笔迹，clear() 铺白底
    def signature; end
  end
end
