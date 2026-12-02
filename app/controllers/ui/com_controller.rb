# frozen_string_literal: true

# 通用组件 com 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/com。
module Ui
  class ComController < BaseController
    # admin-actions：后台快捷操作：读取 data-value 里的 id → 快捷方式 id 映射，用 <template> 克隆出表单，替换页面上对应的占位元素
    def admin_actions; end
    # alert：最简单的组件：读取 content value，调用原生 alert 弹出提示
    def alert; end
    # animate-scroll：内容超出容器时做纵向滚动跑马灯；鼠标移入暂停并保留当前位置，移出后播放一次回到顶部
    def animate_scroll; end
    # animate-typer：打字机轮播：多个 item 依次以 steps() 动画打字展示，停留 hold 毫秒后切换到下一条，循环播放
    def animate_typer; end
    # app：挂在 <body> 上的全局容器：连接时把 URL 里的 auth_token 参数从地址栏移除（避免令牌残留在历史记录里）
    def app; end
    # appear-hidden：页面切到后台（visibilitychange → hidden）时，向 url value 指定的地址 POST 一次埋点，常用于「离开页面」统计
    def appear_hidden; end
    # appear-visible：页面从后台回到前台时，移除自身 controller 并用 Turbo.replace 重新访问当前地址，用于刷新需要实时性的数据块
    def appear_visible; end
    # audio-player：基于 Web Audio API 的音频播放基类，支持 url / auto / loop / link / next：解码远程音频后播放，播放结束可跳转或播放下一段
    def audio_player; end
    # cable：连接时调用 consumer.connection.reopen()，强制重连 Action Cable；常与 visit 组合使用，避免扫码登录后长连接仍属于旧会话
    def cable; end
    # choice：多选标签：点击候选项克隆隐藏 input 与 tag，选中项从候选列表隐藏；点 tag 可还原
    def choice; end
    # clipboard：一键复制：copy() 把 source target 的文本写入剪贴板，并让 toast target 播放淡入淡出动画；copyInput / copyInner 是两种变体
    def clipboard; end
    # common：通用请求工具：cancel 重新访问当前地址、link / streamPost / streamFormPost 发 POST、stream / postInput 按输入发请求、submit 让 Turbo 允许渲染非重定向响应
    def common; end
    # computed-style：用 ResizeObserver 读取挂载元素的实际宽度，写进 aim target 的 style.left，用于让弹出层紧贴父级右边缘
    def computed_style; end
    # count-down：倒计时：连接后每秒更新 count target，归零时启用 disabled target、移除 hidden targets，并可按 reload value 重新访问页面
    def count_down; end
    # custom：自定义组件表单：勾选时把 component value 写入隐藏字段并自动提交表单；tip() 给禁用项标红，submit() 提交所在表单
    def custom; end
    # details：把原生 <details> 变成手风琴：展开时关闭同级的其它 details.details；若配置了 url value，展开时额外 GET 一次（懒加载内容）
    def details; end
    # dispatch：把事件转发给别的 controller：doClick() 调用 modal outlet 上由 click value 指定的方法，stop() 通过 id + controller value 找到任意元素上的 controller 并调用 stop()
    def dispatch_event; end
    # draw-line：关系图连线：点击容器时对内部所有 [data-id] 元素，计算它与目标元素的中点距离和角度，在 body 上生成 .draw-line 线段
    def draw_line; end
    # enter-section：滚动入场动画：IntersectionObserver 监测元素进入视口，给 children target 的子元素依次设置 transition-delay 并切换 has-fade-start / has-fade-end
    def enter_section; end
    # fetch-auto：连接即 Turbo.visit(url value)，用于占位元素被插入页面后自动拉取目标页面（例如异步加载的侧栏）
    def fetch_auto; end
    # fixed-width：把元素当前的实际宽度固化成内联 px 宽度，防止后续内容变化导致布局抖动（例如异步加载的按钮组）
    def fixed_width; end
    # frame-reload：连接时重载最近的 turbo-frame（若有 src），否则用 Turbo.replace 重新访问当前地址；常配合 turbo-stream 插入的占位节点使用
    def frame_reload; end
    # geo：定位：有 url value 时把经纬度 POST 给服务端；有 assign value 时直接把经纬度写进 #latitude / #longitude / #geo 并在元素里显示
    def geo; end
    # gif：逐帧动画：按 duration value 定时切换到下一个兄弟元素（或用 data-next 指定），并把 controller 标识符补挂到下一个元素上，形成链式播放
    def gif; end
    # history-back：返回按钮：有历史记录时 history.back()，没有时按 url value 用 Turbo.replace 回首页；位于历史栈底时自动隐藏返回图标，并在 connect 后移除自身 controller 避免 morph 重复绑定
    def history_back; end
    # history：Turbo 历史栈导航：direct() 按 sessionStorage 里记录的位置回退到指定 url；root() 回到本次 Turbo 会话的起点
    def history; end
    # hover：悬停卡片：有 card target 时显示 / 隐藏它；没有时按 url value 抓取 HTML 片段插到元素前面
    def hover; end
    # mask：生成全屏分享遮罩：show() 往 body 追加 .weui-mask-share 元素，点一下即移除
    def mask; end
    # notice：自动消失的通知：connect 把 duration value 写成 animationDuration，并让 progress target 从 100 递减到 0；close() 直接移除元素
    def notice; end
    # page：无限滚动分页：IntersectionObserver 观察 sentinel target，进入视口时把 url value 加上 page 参数（自动 +1）发起 GET，响应以 turbo-stream 追加下一页
    def page; end
    # player：媒体播放器：继承 audio-player，connect 时同步 <audio>/<video> 时长与 progress target，toggle() 控制播放/暂停并切换封面旋转动画，cutTo() 切到 show value 指定的另一段媒体
    def player; end
    # preview：图片预览弹窗：点击缩略图按 data-index 找到大图，给缩略图加 hover value 指定的类，并把图片写入 preview target；next / prev 前后翻页，hide 关闭 .modal.as-preview
    def preview; end
    # print：打印：doPrint() 创建隐藏 iframe 加载 url value 并调用 print()；batchPrint() 先把所有勾选的 name value 复选框拼成 ids 参数，toggleAll() 全选
    def print; end
    # qy-login：企业微信扫码登录：connect 时用 options value 初始化 WwLogin（默认 id=wx_reg、lang=zh），disconnect 时销毁
    def qy_login; end
    # report：极简上报组件：report() 调用继承来的 post(url value)，把当前操作作为一次 turbo-stream 请求发给服务端
    def report; end
    # scroll-next：滚动到下一个兄弟元素：next() 调用 nextElementSibling.scrollIntoView()，用于分屏引导页
    def scroll_next; end
    # scroll：保留滚动位置：preserve() 记录最近一个 scrollTop > 0 的容器，等 turbo:render 后把新容器滚回原位置，避免 Turbo 渲染后跳回顶部
    def scroll; end
    # search：搜索栏初始化：输入框已有值时显示 cancel target、隐藏 filter target；connect 后移除自身 controller（避免 morph 重复绑定），cancel() 会去掉查询参数重新访问当前路径
    def search; end
    # seats：选座计价：choose() 收集 form target 里所有勾选的表单控件，把其父节点的 data-seat-no 拼成字符串写进 price target
    def seats; end
    # show：悬停显示操作项：connect 给元素绑定 mouseenter / mouseleave，切换 item targets 的 .visibility-hidden；toggle() 还可根据 checkbox 联动 check / hidden targets 与同名字段的禁用状态
    def show; end
    # showcase：商品橱窗：鼠标移入缩略图时给它加 hover value 指定的类（默认 is-border），并把 window target 中相同 data-index 的大图 z-index 提到最前
    def showcase; end
    # slide：横向轮播：继承 TouchController，支持触摸滑动 / 拖拽翻页，delay value > 0 时自动循环播放，dot target 同步指示点
    def slide; end
    # slide-y：全屏纵向滑动（短视频式）：继承 slide，按纵向手势切换 figure 的 z-index 与 top/bottom，实现上下翻页
    def slide_y; end
    # sticky-bottom：吸底状态：IntersectionObserver 以父节点为 root 观察元素，当它没有完全进入视口（intersectionRatio < 1）时切上 .is-active，用于底部工具栏的吸底阴影
    def sticky_bottom; end
    # swipe：侧滑操作条：继承 TouchController，横向手势改变 open target 的宽度并平移整个元素，露出右侧操作区（微信式左滑删除）
    def swipe; end
    # switch：显隐切换：toggle() 给所有 src targets 切换 .display-none，适合一对「列表 / 详情」或「编辑 / 预览」区域
    def switch; end
    # tabs：底部 TabBar 的点击反馈：给每个子项绑定 click，把 svg use 换成 rotate-right 图标并加 .animate-clockwise 旋转，配合 .tabs.as-bottom 使用
    def tabs; end
    # time：时间本地化：把 <time> 的文本或 data-value 里的 ISO 时间，按浏览器时区格式化（默认 YYYY-MM-DD HH:mm，data-format="human" 为带秒格式）；传 locale value 时改用 Intl.DateTimeFormat 预设
    def time; end
    # time-count：时长计时：以 time value 为基准，每秒刷新 element.textContent，正计时或倒计时均可；diff value 可指定只显示某些单位（年/月/日/时/分/秒）
    def time_count; end
    # tr-actions：表格行操作列：读取 data value（含 position / title / icon / href / action / method / confirm 等），用 template_tr_action / template_tr_link 两个 <template> 克隆出按钮或链接，追加成一个带 visibility-hidden 的 td
    def tr_actions; end
    # tree：树形表格折叠：collapse / expand 按 data-depth 前缀隐藏或显示后续兄弟行，并用 SvgController.changeSvg 把箭头在 caret-right / caret-down 间切换，同时改写 data-action 实现状态翻转
    def tree; end
    # tree-remote：远端加载的树形表格：hide value 为真时 collapseDirect() 移除所有同前缀的后续行；collapse() 删除子行并清空 checkbox 里的 expand 字段，expand() 改写 data-action 交给服务端 turbo-stream 重新插入子行
    def tree_remote; end
    # video：视频/音频自动播放兜底：connect 时对带 autoplay 的媒体调用 play()，disconnect 时移除媒体节点释放资源；playNext() 调用继承来的 playAnd 切换到下一段
    def video; end
    # visit：声明式跳转：connect 时按 values 组合执行——frame value 走 turbo-frame 的 modal.visit；method 非 GET 时发带 CSRF 的请求；later value 延时跳转；其余直接 Turbo.visit(url)
    def visit; end
    # sortable：拖拽排序：用 SortableJS 初始化，handle value 指定拖拽把手（默认 .is-drawable）；拖动结束后把 old_index / new_index 以及相邻元素的 id 组成 JSON，PATCH 到子项 data-url 指定的地址
    def sortable; end
    # sort：sortable 的第二个注册名（同一个 SortableController）：项目里在嵌套列表上用 data-controller="sort"，与外层 sortable 分开挂载，避免父子列表共用一个排序实例
    def sort; end
  end
end
