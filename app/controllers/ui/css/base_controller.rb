module Ui
  class Css::BaseController < BaseController

    # choices：选择容器 —— 让选择项容器占满可用宽度
    def choices; end
    # generic：全局基础变量 —— 定义 body、代码、标题等全局排版变量
    def generic; end
    # global：全局附加类 —— 全局辅助类：禁止悬停、顶部贴合
    def global; end
    # main：主体布局 —— 页面主体使用纵向 flex 布局并占满视口高度
    def main; end
    # minireset：样式重置 —— 统一清除常见元素的内外边距
    def minireset; end
    # skeleton：骨架屏 —— 用占位块与占位行模拟加载中的结构
    def skeleton; end

  end
end
