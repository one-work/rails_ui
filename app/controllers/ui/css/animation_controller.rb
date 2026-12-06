module Ui
  class Css::AnimationController < Css::BaseController

    # background：动态渐变背景 —— 使用 CSS 变量驱动的径向渐变背景动画
    def background; end
    # fade：淡入淡出动画 —— 提供淡入、淡出及循环淡入淡出的动画类
    def fade; end
    # rotate：旋转动画 —— 顺时针持续旋转与逆时针旋转动画
    def rotate; end
    # scroll：滚动动画 —— 表格滚动辅助类及向上滚动的动画类
    def scroll; end
    # slide：滑入滑出动画 —— 元素从下方或上方滑入、滑出的动画类
    def slide; end
    # slideshow：逐条轮播文本 —— 用固定高度的容器和 scrollStep 动画循环展示多条文本
    def slideshow; end
    # translate：平移动画预留 —— 该样式文件当前未定义可演示的类名
    def translate; end
    # typer：打字机动画 —— 逐字展开文本，常配合 typer-wrap 保持基线稳定
    def typer; end
    # view_transition：视图切换动画 —— 基于 Turbo 访问方向的 View Transition 动画
    def view_transition; end

  end
end
