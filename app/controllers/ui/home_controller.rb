# frozen_string_literal: true

module Ui
  class HomeController < BaseController
    # 文档站首页，内容由 Ui::ComponentCatalog 驱动。
    def index; end

    # 早期的 slide-y 全屏滑动示例，保留作为对照。
    def swipe
      @videos = [
        'http://qiniu-xinshengyin.work.design/01.mp4',
        'http://qiniu-xinshengyin.work.design/02.mp4',
        'http://qiniu-xinshengyin.work.design/03.mp4'
      ]
    end
  end
end
