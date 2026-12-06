# frozen_string_literal: true

# 企业微信组件 qy 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/qy。
module Ui
  class Stimulus::QyController < Stimulus::BaseController
    # open-data：企业微信通讯录展示：在 WWOpenData 可用时，给每个 tag target 追加 <ww-open-data> 标签（沿用其 type / openid 属性），并监听 update / error 事件；仅当 location.href 等于 url value 时立即渲染
    def open_data; end
    # share-moment：分享到企业微信客户朋友圈：shareImage() 把 text value 与 images value（图片 URL 数组）组装成 attachments 调用 wx.invoke("shareToExternalMoments")
    def share_moment; end
  end
end
