# frozen_string_literal: true

# 表单组件 form 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/form。
module Ui
  class Stimulus::FormController < Stimulus::BaseController
    # amap：高德地图选点：connect 时设置安全密钥并用 AMapLoader 加载 2.0 SDK，初始化地图、AutoComplete、PlaceSearch、Geocoder，选点后把 POINT(lng lat) 写进 input target、把逆地理编码结果写进 address targets
    def amap; end
    # assign：把当前输入框的值同步写入 goal value 指定的元素（一般是隐藏字段），常用于把「显示用输入框」映射到「提交用字段」
    def assign; end
    # button-to：提交前按 mappings value 把页面上其它输入框的值拷贝进表单字段，例如验证码表单提交时把身份信息一并带上
    def button_to; end
    # check：批量勾选：all target 是全选复选框，toggleAll() 勾选/取消所有子项并同步提交表单里的 ids[] 隐藏字段；computeDisplay() 根据已选数量维护全选框的 indeterminate 与「已选择 N」文案
    def check; end
    # coeff：单价 × 数量 = 总价三向联动：改单价或数量重算总价，改总价反算单价
    def coeff; end
    # color-range：主题色拾取器：三个 range（hue / saturation / lightness）联动，动态给饱和度、亮度滑块写渐变背景，并把 --admin-menu / --admin-menu-darker 两个 CSS 变量写到 id value 指定的元素上
    def color_range; end
    # datetime：把 <input type="date"> 的值拆成 Rails 多参数风格的 (1i)/(2i)/(3i) 隐藏字段，便于后端用 compose_date 之类的逻辑接收
    def datetime; end
    # enter：启用 / 禁用：open() 把挂载元素内所有 input 解禁，close() 全部禁用
    def enter; end
    # equal：保持最大值 / 时间顺延：update() 在输入值超过 goal target 时把 goal 同步为新值；updateTime() 按 plus value（dayjs duration 对象）给目标时间加上一段时长，且只在 goal 还是默认值时生效
    def equal; end
    # field：嵌套表单行：add() 克隆当前行、清空 label、把 name/id 里的 [index] 换成新的中间序号并插入下一行；remove() 在存在隐藏 id 字段时补一个 _destroy=1 再移除本行
    def field; end
    # filter-input：筛选表单增强（继承 search-input）：submit() 提交前清掉同名的旧隐藏字段，submitButton() 只保留 data-item 列出的字段，confirm() 在两个日期都填好时自动提交日期区间筛选
    def filter_input; end
    # former：提交别处的表单：submit() 用 id value 找到指定 form，把它的 FormData POST 到 BaseController 的 url value（按 turbo-stream 响应处理）
    def former; end
    # indeterminate：半选状态：connect 时若 partial value 为真，把挂载的复选框设为 indeterminate，用于「部分选中」的全选框
    def indeterminate; end
    # form：表单校验助手：connect 处理 enterKeyHint="next" 的回车跳到下一控件、按 visible value 控制提交按钮；invalid->form#notice 显示本地化的错误提示，input->form#clear 恢复，tip() 标出被改动字段，filter() 提交前禁用空字段
    def form; end
    # input：输入框/复选框通用动作：check() 反选并自动提交、checkedSubmit() 勾选即提交、form()/filter() 有值才提交、link() 用 GET 把值发给后端、blank() 聚焦时清空并在失焦时恢复、remove() 移除自身
    def input; end
    # input-clone：复制输入框：add() 克隆 template target、清空其中的 input/textarea 并聚焦第一个；remove() 删除当前行
    def input_clone; end
    # input-select：点选即提交：select() 把 data-value 写入 input target 并立即 requestSubmit() 所在表单，常配合 .panel 构成的候选列表使用
    def input_select; end
    # keyboard：自定义数字键盘：enter()/zeroEnter() 累加数字，dot() 加小数点，backspace() 退格；digit value 限制小数位，输入有效数字后解除 submit target 的禁用
    def keyboard; end
    # modify：步进器：plus()/minus() 按 step value（默认取 input.step）增减 input target 并派发 change；submit value 为真时自动提交；total + quantity values 可同时计算可分配份数
    def modify; end
    # picker：弹窗选值：confirmValue() 把 input value 写入 id value 指定的输入框，然后移除 modal outlet 元素；clear() 清掉指定节点之后的所有兄弟节点（级联选择器清空下级）
    def picker; end
    # picture：ActiveStorage 直传图片：upload() 逐个文件做本地预览并创建 DirectUploadController 直传，previewUrl() 克隆 preview target 生成缩略图，hiddenIcon() 隐藏上传图标，removePreview() 移除预览并恢复 file input
    def picture; end
    # picture-select：从图库选图：select() 用 data-value 生成隐藏字段插到 id value 指定元素前，移除 #modal，并调用同页 picture controller 的 previewUrl() 显示所选图片
    def picture_select; end
    # qq-map：腾讯地图选点：connect 先取浏览器定位（失败时用 geo value 或北京坐标），初始化 TMap 地图与可拖拽 marker；doSelected() 把 locationPicker 返回的经纬度 / POI 名称写进一组按 name + index 命名的隐藏字段
    def qq_map; end
    # search-input：搜索框即时提交：input target 输入时按 url value 用 POST 发给后端（turbo-stream），没有 url 时直接 requestSubmit；中文输入法用 compositionstart/compositionend 避免拼音过程触发请求；cancel / checkBlank 处理空值与提交按钮状态
    def search_input; end
    # single-input：底部单行表单：input target 连接时去掉 id、设置 enterKeyHint=done，回车或失焦且值有变化时自动提交；select target 点击即提交
    def single_input; end
    # sse：Server-Sent Events 接收：connect 用 url value 建立 EventSource，监听 message 与 done 事件，把返回的 text 追加到 #receive_<id> 容器并滚动 #chat_box 到底部，done 时关闭连接
    def sse; end
    # sse-form：SSE 表单提交：commit() 阻止默认提交、清空表单、克隆 sse-send outlet 作为「我的消息」气泡，然后 fetch 表单 action 并按行解析 data: 增量文本追加到 #chat_box
    def sse_form; end
    # sse-receive：SSE 消息气泡（接收侧）：只有 content target，作为 sse-form 的 outlet 被克隆，其它逻辑由 sse-form / sse 负责
    def sse_receive; end
    # sse-send：SSE 消息气泡（发送侧）：只有 content target，sse-form 提交时克隆它并写入用户刚发的内容
    def sse_send; end
    # taxon：级联分类选择：choose() 把选中的 node_id、当前元素 id 以及 params value 拼进 url，GET 一个 turbo-stream 响应并渲染；清空选项时 remove 掉所有带相同 title value 的下级 select
    def taxon; end
    # time-range：时间段快捷选择：点击带 data-start-at / data-finish-at 的按钮，把两个时间写入 start / finish target，省去手动填两个 datetime-local
    def time_range; end
    # total：金额合计三向联动：改优惠（reduce）或利润（profit）重算总价，改总价反算优惠 / 利润；计算基于 defaultValue，避免多次改动累积误差
    def total; end
    # typer：远端自动补全：input target 输入时把值 POST 给 url value（turbo-stream 返回候选列表），中文输入法结束后再触发；choose() 把候选项的 data-id / data-name 写回 value / input target 并清空候选区
    def typer; end
    # typer-local：本地自动补全：输入框聚焦时展开 container target，输入时按 data-name 前缀过滤候选、把匹配片段用 .text-warning 高亮；choose() 把 data-id / data-name 写回 value / input target 并收起列表
    def typer_local; end
  end
end
