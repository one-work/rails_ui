# frozen_string_literal: true

# Bulma 组件 bulma 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/bulma。
module Ui
  class BulmaController < BaseController
    # auto-active：给链接做当前页高亮：连接时比较 element.pathname 与 location.pathname，相同则加 .is-active
    def auto_active; end
    # bulma-dropdown：最薄的一层：appear() 给 .dropdown 切换 .is-active，由 data-action 触发
    def bulma_dropdown; end
    # menu：侧边菜单选中态：enter() 清掉所有 .menu-list 子项上的 .is-active，再给被点击的项加上
    def menu; end
    # menu-popup：侧栏二级弹出菜单：鼠标移入 / 移出打开关闭 .is-active，并按弹出层实际高度决定向上还是向下展开；aimTargetConnected 用 ResizeObserver 把弹出层贴到父级右边缘
    def menu_popup; end
    # modal：弹窗生命周期：show/hide/toggle 切换 .is-active 与 html.clipped；close() 移除节点；submitClose() 先提交表单再关闭；closeCheck() 会检查表单是否被改动并弹确认框，防止误关丢失输入
    def modal; end
    # navbar：导航栏：scroll value 为真时随滚动在 old-class / new-class 之间切换（并同步显隐 old / new targets），toggle() 切换汉堡按钮与 menu target 的 .is-active
    def navbar; end
    # popup：浮层菜单：popup target 接入时先隐藏 menu / overlay；open() 同时显示，hidden() 再次隐藏，close() 移除触发元素与 popup target
    def popup; end
    # skeleton：骨架屏收尾：appear(event) 从触发元素的父节点上移除 .is-skeleton，通常绑在图片的 load 事件上，内容加载完成后关掉占位动画
    def skeleton; end
  end
end
