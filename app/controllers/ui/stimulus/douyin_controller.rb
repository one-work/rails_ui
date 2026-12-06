# frozen_string_literal: true

# 抖音小程序组件 douyin 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/douyin。
module Ui
  class Stimulus::DouyinController < Stimulus::BaseController
    # douyin-program：抖音小程序跳转：继承 ProgramController，direct value 时 connect 直接 navTo()，noticeUrl() 用 tt.miniProgram.postMessage 回传 url；跳转成功后切换 show / hidden target
    def douyin_program; end
  end
end
