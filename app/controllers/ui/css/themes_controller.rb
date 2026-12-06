module Ui
  class Css::ThemesController < Css::BaseController

    # dark：暗色主题 —— data-theme 切换暗色配色
    def dark; end
    # light：亮色主题 —— 默认亮色配色及调色板变量
    def light; end
    # setup：主题初始化 —— 主题变量注册与切换入口
    def setup; end

  end
end
