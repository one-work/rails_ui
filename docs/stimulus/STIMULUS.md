# rails_ui Stimulus 组件文档

> 本文件是早期整理的离线快照，仅用于查阅人工补充说明；其中组件数量、注册状态和 API 可能滞后，
> 均以源码及在线文档页为准。当前在线详情页直接读取 `docs/stimulus/<分组>/<组件>.md` 中的说明，
> 示例视图负责演示，二者都不再作为独立组件清单。
> 在线示例：启动应用后访问 `/ui`（文档站首页），侧边栏可跳转每个组件。

## 约定

- 注册名写在 `data-controller` 上；绝大多数组件**没有同名 CSS 类**，请搭配 `app/stylesheets` 的 Bulma 原生类与 `as-*` 二开类使用。
- `app/javascript/application.js` 只默认注册 com / form / bulma / channels / turbo；antv / wx / qy / douyin / calendar 需额外入口。
- `app/stylesheets` 是嵌套 git submodule，本文档站只复用、不修改。
- `.slide-y`、`.is-skeleton`、`.events`、`.has-animate-color` 源码存在但未被 `_index.scss` 转发，未编译进 `application.css`。
- 依赖外部运行时（微信、地图、Action Cable、SSE、第三方 SDK）的组件，示例页用 `<template>` 展示结构，避免无依赖时报错。

## 组件总览

| 分组 | 组件数 | 说明 |
| --- | ---: | --- |
| 通用组件 com | 56 | 挂载在任意 DOM 上的通用交互，随 application.js 默认注册，页面里写 data-controller 即可生效。 |
| 表单组件 form | 34 | 表单增强：校验、联动、上传、自动补全、SSE 等，随 application.js 默认注册。 |
| Bulma 组件 bulma | 8 | Bulma 组件的开合与状态切换，复用 app/stylesheets/bulma 原生与 *_ext 样式。 |
| 图表组件 antv | 5 | 基于 @antv/g2 的图表封装。默认不随 application.js 注册，文档站通过 head_extra_js 额外引入 antv.js。 |
| 日历组件 calendar | 1 | FullCalendar 月视图封装。宿主应用目前没有对应的 JS 入口，需要自行 import rails_ui/stimulus/calendar。 |
| Action Cable 组件 channels | 6 | Action Cable 订阅封装，随 application.js 默认注册；需要服务端频道配合。 |
| Turbo 组件 turbo | 2 | Turbo Frame 辅助组件，随 application.js 默认注册。 |
| 微信组件 wx | 7 | 微信 JSSDK / 小程序封装，宿主应用需引入 wechat.js / wx.js，且只在微信环境内可用。 |
| 企业微信组件 qy | 2 | 企业微信 JSSDK 封装，宿主应用需引入 qy.js，且只在企业微信环境内可用。 |
| 抖音小程序组件 douyin | 1 | 抖音小程序封装，宿主应用需引入 douyin.js。 |
| 未注册组件 extra | 3 | 源码存在于 stimulus 目录，但没有在分组注册文件里注册；文档保留说明，示例需要先注册才能生效。 |

共 125 个组件。

## 通用组件 com

挂载在任意 DOM 上的通用交互，随 application.js 默认注册，页面里写 data-controller 即可生效。

### `admin-actions` — 后台快捷操作

后台快捷操作：读取 data-value 里的 id → 快捷方式 id 映射，用 <template> 克隆出表单，替换页面上对应的占位元素。

- 源码：`app/javascripts/stimulus/com/admin-actions.js`
- 注册：是
- 示例页：`/ui/stimulus/com/admin_actions`
- Targets：—
- Values：action (String), data (Object)
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`button_to`, `box`, `button`, `is-small`
- 二开组件类：`button_to`
- work 项目用例：`engine/rails_com/app/views/admin/home/index.html.erb:4`

最小用法：

```html
<template id="template_admin_actions"><form class="button_to" method="post"><button class="button">操作</button></form></template>
<div id="shortcut_1">占位</div>
<div data-controller="admin-actions" data-admin-actions-data-value='{"shortcut_1":"42"}'></div>
```

项目内真实用法：

```erb
<div data-controller="admin-actions" data-admin-actions-data-value="<%= @shortcuts.to_json %>"></div>
```

> 备注：依赖宿主应用提供 id 为 template_admin_actions 的 <template>，克隆出的 form.action 固定指向 /org/admin/shortcuts/:id。

### `alert` — 弹窗提示

最简单的组件：读取 content value，调用原生 alert 弹出提示。常挂在链接上做「请先补充资料」之类的拦截提示。

- 源码：`app/javascripts/stimulus/com/alert.js`
- 注册：是
- 示例页：`/ui/stimulus/com/alert`
- Targets：—
- Values：content (String)
- Classes：—
- Outlets：—
- 方法：alert
- 复用样式：`button`
- work 项目用例：`engine/rails_trade/app/views/trade/my/carts/_cart_address.html.erb:2`

最小用法：

```html
<button data-controller="alert" data-alert-content-value="请先完善资料" data-action="click->alert#alert" class="button">点我</button>
```

项目内真实用法：

```erb
<%= link_to({ controller: 'ship/my/addresses' }, data: { controller: 'alert', alert_content_value: '请先设置地址', action: 'alert#alert' }, class: 'weui-btn') do %>
```

### `animate-scroll` — 滚动跑马灯

内容超出容器时做纵向滚动跑马灯；鼠标移入暂停并保留当前位置，移出后播放一次回到顶部。速度由 speed value 控制（px/s）。

- 源码：`app/javascripts/stimulus/com/animate-scroll.js`
- 注册：是
- 示例页：`/ui/stimulus/com/animate_scroll`
- Targets：scroll
- Values：speed (Number)
- Classes：—
- Outlets：—
- 方法：connect, resetAnimate, resetScroll
- 复用样式：`has-animate-scrollUp`, `box`, `content`
- 二开组件类：`has-animate-scrollUp`

最小用法：

```html
<div data-controller="animate-scroll" data-animate-scroll-speed-value="50" style="height:120px;overflow:hidden">
  <div data-animate-scroll-target="scroll" class="has-animate-scrollUp">长内容…</div>
</div>
```

> 备注：滚动距离小于 100px 时组件直接返回，不会启用动画；CSS 变量 --animate-scroll-from / --animate-duration 由 JS 写入。

### `animate-typer` — 打字机轮播

打字机轮播：多个 item 依次以 steps() 动画打字展示，停留 hold 毫秒后切换到下一条，循环播放。

- 源码：`app/javascripts/stimulus/com/animate-typer.js`
- 注册：是
- 示例页：`/ui/stimulus/com/animate_typer`
- Targets：item
- Values：interval (Number), hold (Number)
- Classes：—
- Outlets：—
- 方法：connect, disconnect, type, holdThenNext
- 复用样式：`is-4`, `typer-wrap`, `display-none`, `title`
- 二开组件类：`is-4`, `typer-wrap`
- work 项目用例：`app/views/home/index.html.erb:9`

最小用法：

```html
<h2 class="typer-wrap" data-controller="animate-typer" data-animate-typer-interval-value="300">
  <span class="display-none" data-animate-typer-target="item">第一句</span>
  <span class="display-none" data-animate-typer-target="item">第二句</span>
</h2>
```

项目内真实用法：

```erb
<h2 class="title is-3 my-0 typer-wrap text-primary" data-controller="animate-typer">
```

> 备注：每个 item 初始应带 .display-none；组件通过 .has-animate-typer（bulma/animation/typer.scss）实现逐字动画。

### `app` — 全局容器

挂在 <body> 上的全局容器：连接时把 URL 里的 auth_token 参数从地址栏移除（避免令牌残留在历史记录里）。文档站布局已经默认挂载。

- 源码：`app/javascripts/stimulus/com/app.js`
- 注册：是
- 示例页：`/ui/stimulus/com/app`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/layouts/_application_head.html.erb:18`

最小用法：

```html
<body data-controller="app"> … </body>
```

项目内真实用法：

```erb
<body data-controller="app">
```

> 备注：这是布局级组件，示例页不再重复挂载；下面只展示它在布局中的用法。

### `appear-hidden` — 离开页面埋点

页面切到后台（visibilitychange → hidden）时，向 url value 指定的地址 POST 一次埋点，常用于「离开页面」统计。

- 源码：`app/javascripts/stimulus/com/appear-hidden.js`
- 注册：是
- 示例页：`/ui/stimulus/com/appear_hidden`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`

最小用法：

```html
<div data-controller="appear-hidden" data-appear-hidden-url-value="/stats/leave"></div>
```

> 备注：继承自 BaseController 的 post()，响应按 turbo-stream 处理；无 url value 时 connect 直接返回。

> 示例页以结构示意呈现（外部运行时依赖）。

### `appear-visible` — 回到前台刷新

页面从后台回到前台时，移除自身 controller 并用 Turbo.replace 重新访问当前地址，用于刷新需要实时性的数据块。

- 源码：`app/javascripts/stimulus/com/appear-visible.js`
- 注册：是
- 示例页：`/ui/stimulus/com/appear_visible`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`as-boxed`, `as-show`
- 二开组件类：`as-boxed`, `as-show`
- work 项目用例：`engine/rails_trade/app/views/trade/my/orders/_order_for_payment.html+phone.erb:1`

最小用法：

```html
<dl data-controller="appear-visible" class="as-show as-boxed"> … </dl>
```

项目内真实用法：

```erb
<dl data-controller="appear-visible" class="as-show as-boxed mb-3">
```

> 备注：组件会 Turbo.visit(location, { action: "replace" })，需要 Turbo 环境。

### `audio-player` — 音频播放基类

基于 Web Audio API 的音频播放基类，支持 url / auto / loop / link / next：解码远程音频后播放，播放结束可跳转或播放下一段。player 与 video 都继承它。

- 源码：`app/javascripts/stimulus/com/audio-player.js`
- 注册：是
- 示例页：`/ui/stimulus/com/audio_player`
- Targets：—
- Values：auto (String), url (String), link (String), loop (Boolean), next (Boolean)
- Classes：—
- Outlets：—
- 方法：initialize, connect, disconnect, stop, play, autoPlay, doPlay, doFetch, doStart, playNext, playAnd, goPlayNext
- 复用样式：`box`, `button`, `is-small`

最小用法：

```html
<div data-controller="audio-player" data-audio-player-url-value="/audio/demo.mp3">
  <button data-action="click->audio-player#play">播放</button>
</div>
```

> 备注：initialize 会创建 window.audioContext；doFetch 用 fetch + decodeAudioData，音频地址需允许跨域。作为基类，通常直接使用 player / video。

> 示例页以结构示意呈现（外部运行时依赖）。

### `cable` — 重连长连接

连接时调用 consumer.connection.reopen()，强制重连 Action Cable；常与 visit 组合使用，避免扫码登录后长连接仍属于旧会话。

- 源码：`app/javascripts/stimulus/com/cable.js`
- 注册：是
- 示例页：`/ui/stimulus/com/cable`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`
- work 项目用例：`engine/rails_auth/app/views/application/_visit_logout.html.erb:8`

最小用法：

```html
<div data-controller="visit cable" data-visit-url-value="/home"></div>
```

项目内真实用法：

```erb
<div data-controller="visit cable" data-visit-url-value="...">
```

### `choice` — 多选标签

多选标签：点击候选项克隆隐藏 input 与 tag，选中项从候选列表隐藏；点 tag 可还原。依赖 Choices.js 的样式约定，但组件本身只用原生 DOM。

- 源码：`app/javascripts/stimulus/com/choice.js`
- 注册：是
- 示例页：`/ui/stimulus/com/choice`
- Targets：template, tag, list, overlay
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, select, toggle, restore, close
- 复用样式：`choices`, `dropdown-menu`, `box`, `button`, `display-none`, `is-small`, `tag`
- 二开组件类：`choices`, `dropdown-menu`
- work 项目用例：`engine/rails_notice/app/views/notice/admin/announcement_organs/_new_form.html.erb:4`

最小用法：

```html
<div data-controller="choice" class="choices">
  <input type="hidden" name="tag_ids[]" data-choice-target="template">
  <span data-choice-target="tag" class="tag display-none"><span></span></span>
  <div data-choice-target="list" class="dropdown-menu display-none">
    <a data-id="1" data-title="设计" data-action="click->choice#select">设计</a>
  </div>
  <div data-choice-target="overlay" data-action="click->choice#close" class="display-none"></div>
  <button data-action="click->choice#toggle">选择</button>
</div>
```

项目内真实用法：

```erb
<%= f.collection_select :organ_id, ..., { data: { controller: 'choice' } } %>
```

> 备注：template target 必须是 hidden input（select 里会 cloned.value = ...），tag target 的第一个子元素用来写标题。restore() 里的选择器写成 [data-id="..." 缺少右方括号，点击删除会抛错，因此示例不放删除按钮。.choices 来自 bulma/base/choices.scss。

### `clipboard` — 一键复制

一键复制：copy() 把 source target 的文本写入剪贴板，并让 toast target 播放淡入淡出动画；copyInput / copyInner 是两种变体。

- 源码：`app/javascripts/stimulus/com/clipboard.js`
- 注册：是
- 示例页：`/ui/stimulus/com/clipboard`
- Targets：source, toast
- Values：—
- Classes：—
- Outlets：—
- 方法：copyInput, copyInner, copy
- 复用样式：`clipboard`, `copy`, `truncate`, `box`, `button`, `display-none`, `is-small`, `tag`
- 二开组件类：`clipboard`, `copy`, `truncate`
- work 项目用例：`engine/rails_auth/app/views/auth/panel/oauth_users/_show_table.html.erb:7`

最小用法：

```html
<div data-controller="clipboard" class="clipboard">
  <span data-clipboard-target="source" class="truncate">要复制的文本</span>
  <button data-action="click->clipboard#copy" class="copy button">复制</button>
  <span data-clipboard-target="toast" class="display-none">已复制</span>
</div>
```

项目内真实用法：

```erb
<dd data-controller="clipboard">
  <span data-clipboard-target="source" class="is-wrap"><%= @oauth_user.user_id %></span>
  <span data-action="click->clipboard#copy" class="tag is-badge is-danger">复制</span>
  <span data-clipboard-target="toast" class="tag is-badge is-success display-none">…</span>
</dd>
```

> 备注：navigator.clipboard 只在安全上下文（HTTPS / localhost）可用；.clipboard / .truncate / .copy 来自 bulma/expand/clipboard.scss。

### `common` — 通用请求

通用请求工具：cancel 重新访问当前地址、link / streamPost / streamFormPost 发 POST、stream / postInput 按输入发请求、submit 让 Turbo 允许渲染非重定向响应。

- 源码：`app/javascripts/stimulus/com/common.js`
- 注册：是
- 示例页：`/ui/stimulus/com/common`
- Targets：—
- Values：body (String)
- Classes：—
- Outlets：—
- 方法：cancel, link, streamPost, streamFormPost, stream, postInput, submit
- 复用样式：`box`, `button`, `is-small`
- work 项目用例：`engine/rails_bench/app/views/bench/admin/tasks/_new.html.erb:1`

最小用法：

```html
<div data-controller="common" data-common-url-value="/endpoint" data-common-body-value="{}">
  <button data-action="click->common#link">发起请求</button>
</div>
```

项目内真实用法：

```erb
<%= form_with ..., data: { controller: 'common' } do |f| %>
```

> 备注：继承自 BaseController，请求统一用 @rails/request.js 并期望 turbo-stream 响应。

> 示例页以结构示意呈现（外部运行时依赖）。

### `computed-style` — 计算弹出层偏移

用 ResizeObserver 读取挂载元素的实际宽度，写进 aim target 的 style.left，用于让弹出层紧贴父级右边缘。

- 源码：`app/javascripts/stimulus/com/computed-style.js`
- 注册：是
- 示例页：`/ui/stimulus/com/computed_style`
- Targets：aim
- Values：—
- Classes：—
- Outlets：—
- 方法：aimTargetConnected
- 复用样式：`as-popup`, `dropdown-content`, `dropdown-menu`, `dropdown-trigger`, `button`, `dropdown`, `is-small`
- 二开组件类：`as-popup`, `dropdown-content`, `dropdown-menu`, `dropdown-trigger`
- work 项目用例：`engine/rails_com/app/views/panel/_auth_navbar.html.erb:1`

最小用法：

```html
<div data-controller="computed-style" class="dropdown is-hoverable">
  <div data-computed-style-target="aim" class="dropdown-menu">…</div>
</div>
```

项目内真实用法：

```erb
<div data-controller="computed-style" class="dropdown is-hoverable ...">
```

### `count-down` — 倒计时按钮

倒计时：连接后每秒更新 count target，归零时启用 disabled target、移除 hidden targets，并可按 reload value 重新访问页面。常用于短信验证码按钮。

- 源码：`app/javascripts/stimulus/com/count-down.js`
- 注册：是
- 示例页：`/ui/stimulus/com/count_down`
- Targets：count, hidden, disabled
- Values：time (Number), base (Number), get (String), reload (Boolean)
- Classes：—
- Outlets：—
- 方法：connect, countDown, resetCounter, setCount, defaultCounter
- 复用样式：`has-addons`, `button`, `control`, `field`, `input`
- 二开组件类：`has-addons`
- work 项目用例：`engine/rails_auth/app/views/auth/board/accounts/_account.html.erb:26`

最小用法：

```html
<button data-controller="common count-down" data-count-down-time-value="60"
          data-count-down-target="count disabled" disabled>获取验证码 60秒</button>
```

项目内真实用法：

```erb
data-controller="common count-down"
```

> 备注：count target 是 input 时才写成「文本 + N秒」，否则显示补零数字；disabled target 在归零时被解除禁用并改成 get value 文案。

### `custom` — 组件配置表单

自定义组件表单：勾选时把 component value 写入隐藏字段并自动提交表单；tip() 给禁用项标红，submit() 提交所在表单。

- 源码：`app/javascripts/stimulus/com/custom.js`
- 注册：是
- 示例页：`/ui/stimulus/com/custom`
- Targets：tip
- Values：component (String)
- Classes：—
- Outlets：—
- 方法：tip, toggle, submit
- 复用样式：`as-actions`, `grid`, `box`, `checkbox`
- 二开组件类：`as-actions`, `grid`
- work 项目用例：`engine/rails_factory/app/views/application/_production_dispatch_modal.html.erb:1`

最小用法：

```html
<div data-controller="custom" data-custom-component-value="banner" class="grid gap-2 as-actions">
  <input type="checkbox" data-action="change->custom#toggle">
  <span data-custom-target="tip">提示</span>
</div>
```

项目内真实用法：

```erb
<div data-controller="custom" class="grid gap-2 as-actions">
```

> 备注：toggle() 会调用 form.requestSubmit()，需要真实的 form 与 component_id 字段；缺少 form 时点击会报错，示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `details` — 手风琴折叠

把原生 <details> 变成手风琴：展开时关闭同级的其它 details.details；若配置了 url value，展开时额外 GET 一次（懒加载内容）。

- 源码：`app/javascripts/stimulus/com/details.js`
- 注册：是
- 示例页：`/ui/stimulus/com/details`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, open
- 复用样式：`as-boxed`, `details`, `content`
- 二开组件类：`as-boxed`, `details`
- work 项目用例：`engine/rails_com/app/views/com/my/ssh_keys/show.html.erb:11`

最小用法：

```html
<details data-controller="details" class="details as-boxed">
  <summary>标题</summary><div>内容</div>
</details>
```

项目内真实用法：

```erb
<details data-controller="details" class="details as-boxed mt-3">
```

> 备注：url value 来自继承的 BaseController，展开时会发 GET 并期望 turbo-stream 响应。

### `dispatch` — 事件转发

把事件转发给别的 controller：doClick() 调用 modal outlet 上由 click value 指定的方法，stop() 通过 id + controller value 找到任意元素上的 controller 并调用 stop()。

- 源码：`app/javascripts/stimulus/com/dispatch.js`
- 注册：是
- 示例页：`/ui/stimulus/com/dispatch`
- Targets：—
- Values：id (String), controller (String), action (String), click (String)
- Classes：—
- Outlets：modal
- 方法：stop, doClick
- 复用样式：`box`, `button`, `is-small`
- work 项目用例：`engine/rails_trade/app/views/trade/admin/orders/_new_item.html+phone.erb:2`

最小用法：

```html
<div data-controller="dispatch" data-dispatch-click-value="show"
       data-dispatch-modal-outlet="#modal">
  <button data-action="click->dispatch#doClick">打开</button>
</div>
```

项目内真实用法：

```erb
data-controller="dispatch"
```

> 备注：依赖 Stimulus outlet（data-dispatch-modal-outlet）；没有 outlet 时点击会报错，示例用结构示意。示例页路径是 /ui/stimulus/com/dispatch：action 使用 dispatch_event，避免覆盖 ActionController::Metal#dispatch(name, req, res)。

> 示例页以结构示意呈现（外部运行时依赖）。

### `draw-line` — 关系连线

关系图连线：点击容器时对内部所有 [data-id] 元素，计算它与目标元素的中点距离和角度，在 body 上生成 .draw-line 线段。

- 源码：`app/javascripts/stimulus/com/draw-line.js`
- 注册：是
- 示例页：`/ui/stimulus/com/draw_line`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：link, drawLine
- 复用样式：`box`, `tag`
- work 项目用例：`engine/rails_com/app/views/meta/panel/records/_reflections/_has_many.html.erb:10`

最小用法：

```html
<tbody data-controller="draw-line" data-action="click->draw-line#link">
  <div data-id="source">…</div>
</tbody>
```

项目内真实用法：

```erb
<tbody data-controller="draw-line" data-action="click->draw-line#link">
```

### `enter-section` — 滚动入场动画

滚动入场动画：IntersectionObserver 监测元素进入视口，给 children target 的子元素依次设置 transition-delay 并切换 has-fade-start / has-fade-end。

- 源码：`app/javascripts/stimulus/com/enter-section.js`
- 注册：是
- 示例页：`/ui/stimulus/com/enter_section`
- Targets：order, children
- Values：threshold (Number), delay (Number)
- Classes：—
- Outlets：—
- 方法：connect, zz, zzz, endXx, cancelXx, xx, disconnect
- 复用样式：`card-content`, `cards`, `has-fade-start`, `is-3`, `card`, `title`
- 二开组件类：`card-content`, `cards`, `has-fade-start`, `is-3`
- work 项目用例：`engine/rails_markdown/app/views/md_layout/_work_card.html+phone.erb:1`

最小用法：

```html
<div data-controller="enter-section" data-enter-section-target="children"
       data-enter-section-threshold-value="0.15" class="cards is-3">
  <div class="card has-fade-start">…</div>
</div>
```

项目内真实用法：

```erb
<div data-controller="enter-section" data-enter-section-threshold-value="0.15" class="card has-fade-start">
```

> 备注：复用 .cards.is-3（bulma/components/card_ext.scss）与 .has-fade-* （bulma/transition/translate.scss）。

### `fetch-auto` — 自动访问

连接即 Turbo.visit(url value)，用于占位元素被插入页面后自动拉取目标页面（例如异步加载的侧栏）。

- 源码：`app/javascripts/stimulus/com/fetch-auto.js`
- 注册：是
- 示例页：`/ui/stimulus/com/fetch_auto`
- Targets：—
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`

最小用法：

```html
<div data-controller="fetch-auto" data-fetch-auto-url-value="/ui/stimulus/com/notice"></div>
```

> 备注：connect 即跳转，文档站用结构示意，避免打开页面就被重定向。

> 示例页以结构示意呈现（外部运行时依赖）。

### `fixed-width` — 固定当前宽度

把元素当前的实际宽度固化成内联 px 宽度，防止后续内容变化导致布局抖动（例如异步加载的按钮组）。

- 源码：`app/javascripts/stimulus/com/fixed-width.js`
- 注册：是
- 示例页：`/ui/stimulus/com/fixed_width`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`

最小用法：

```html
<div data-controller="fixed-width" class="box">内容</div>
```

### `frame-reload` — 重载当前帧

连接时重载最近的 turbo-frame（若有 src），否则用 Turbo.replace 重新访问当前地址；常配合 turbo-stream 插入的占位节点使用。

- 源码：`app/javascripts/stimulus/com/frame-reload.js`
- 注册：是
- 示例页：`/ui/stimulus/com/frame_reload`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`

最小用法：

```html
<div data-controller="frame-reload"></div>
```

> 备注：connect 即触发刷新，示例页用结构示意，避免无限刷新。

> 示例页以结构示意呈现（外部运行时依赖）。

### `geo` — 浏览器定位

定位：有 url value 时把经纬度 POST 给服务端；有 assign value 时直接把经纬度写进 #latitude / #longitude / #geo 并在元素里显示。

- 源码：`app/javascripts/stimulus/com/geo.js`
- 注册：是
- 示例页：`/ui/stimulus/com/geo`
- Targets：—
- Values：assign (Boolean)
- Classes：—
- Outlets：—
- 方法：connect, url, assign
- 复用样式：`box`
- work 项目用例：`engine/rails_org/app/views/org/organs/index.html+phone.erb:9`

最小用法：

```html
<div data-controller="geo" data-geo-assign-value="true" id="geo_result"></div>
```

项目内真实用法：

```erb
<div data-controller="geo" data-geo-url-value="..."></div>
```

> 备注：会请求浏览器定位权限；示例页用结构示意，避免无授权弹窗。

> 示例页以结构示意呈现（外部运行时依赖）。

### `gif` — 逐帧动画

逐帧动画：按 duration value 定时切换到下一个兄弟元素（或用 data-next 指定），并把 controller 标识符补挂到下一个元素上，形成链式播放。

- 源码：`app/javascripts/stimulus/com/gif.js`
- 注册：是
- 示例页：`/ui/stimulus/com/gif`
- Targets：—
- Values：duration (Number)
- Classes：—
- Outlets：—
- 方法：connect, showNext, innerShowNext
- 复用样式：`box`, `display-none`, `tag`

最小用法：

```html
<div data-controller="gif" data-gif-duration-value="800">
  <div data-action="click->gif#showNext">第 1 帧</div><div class="display-none">第 2 帧</div>
</div>
```

> 备注：innerShowNext 用 el.dataset.add("controller", ...) 给下一个兄弟元素补挂 controller 形成链式播放；最后一帧没有兄弟元素时会访问 null.style，因此文档站用结构示意，避免定时器改动页面其它节点。

> 示例页以结构示意呈现（外部运行时依赖）。

### `history-back` — 返回上一页

返回按钮：有历史记录时 history.back()，没有时按 url value 用 Turbo.replace 回首页；位于历史栈底时自动隐藏返回图标，并在 connect 后移除自身 controller 避免 morph 重复绑定。

- 源码：`app/javascripts/stimulus/com/history-back.js`
- 注册：是
- 示例页：`/ui/stimulus/com/history_back`
- Targets：—
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_com/app/views/panel/_top_bar.html+phone.erb:2`

最小用法：

```html
<button id="history-button" data-controller="history-back" data-history-back-url-value="/" class="is-link">返回</button>
```

项目内真实用法：

```erb
<button id="history-button" data-controller="history-back" class="left">
```

### `history` — 历史栈导航

Turbo 历史栈导航：direct() 按 sessionStorage 里记录的位置回退到指定 url；root() 回到本次 Turbo 会话的起点。

- 源码：`app/javascripts/stimulus/com/history.js`
- 注册：是
- 示例页：`/ui/stimulus/com/history`
- Targets：—
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：direct, root
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_com/app/views/panel/_top_bar.html+phone.erb:6`

最小用法：

```html
<button data-controller="history" data-history-url-value="/orders" data-action="history#root">回到根页</button>
```

项目内真实用法：

```erb
<button data-controller="history" data-action="history#root" class="right">
```

> 备注：依赖 Turbo.session.history 与 history.state.turbo，示例用结构示意避免打断文档站浏览。

> 示例页以结构示意呈现（外部运行时依赖）。

### `hover` — 悬停卡片

悬停卡片：有 card target 时显示 / 隐藏它；没有时按 url value 抓取 HTML 片段插到元素前面。disconnect 会移除 card target。

- 源码：`app/javascripts/stimulus/com/hover.js`
- 注册：是
- 示例页：`/ui/stimulus/com/hover`
- Targets：card
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：show, hide, disconnect
- 复用样式：`box`, `display-none`, `tag`
- work 项目用例：`engine/rails_trade/app/views/trade/admin/carts/_show/_index_tbody.html.erb:16`

最小用法：

```html
<span data-controller="hover" data-action="mouseenter->hover#show mouseleave->hover#hide">
  <div data-hover-target="card" class="display-none">卡片内容</div>
</span>
```

项目内真实用法：

```erb
<span data-controller="hover" data-hover-url-value="...">
```

### `mask` — 分享遮罩

生成全屏分享遮罩：show() 往 body 追加 .weui-mask-share 元素，点一下即移除。

- 源码：`app/javascripts/stimulus/com/mask.js`
- 注册：是
- 示例页：`/ui/stimulus/com/mask`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：show
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_crm/app/views/crm/me/sources/_head.html.erb:13`

最小用法：

```html
<button data-controller="mask" data-action="click->mask#show" class="button">显示遮罩</button>
```

项目内真实用法：

```erb
data-controller="mask"
```

> 备注：.weui-mask-share 定义在 bulma_phone/expand/mask.scss，只编译进 phone.css；桌面端 application.css 下遮罩没有样式，但点击仍可移除。

### `notice` — 自动消失通知

自动消失的通知：connect 把 duration value 写成 animationDuration，并让 progress target 从 100 递减到 0；close() 直接移除元素。

- 源码：`app/javascripts/stimulus/com/notice.js`
- 注册：是
- 示例页：`/ui/stimulus/com/notice`
- Targets：progress
- Values：duration (Number)
- Classes：—
- Outlets：—
- 方法：connect, close, disconnect
- 复用样式：`has-animate-auto-fade`, `delete`, `is-small`
- 二开组件类：`has-animate-auto-fade`
- work 项目用例：`engine/rails_com/app/views/application/_alert.html.erb:3`

最小用法：

```html
<div data-controller="notice" data-notice-duration-value="5" class="notification has-animate-auto-fade">
  <button class="delete" data-action="notice#close"></button>
  <progress data-notice-target="progress" class="progress is-small" value="100" max="100"></progress>
  消息内容
</div>
```

项目内真实用法：

```erb
<div data-controller="notice" data-turbo-cache="false" class="has-animate-auto-fade">
```

> 备注：淡出动画来自 .has-animate-auto-fade（bulma/animation/fade.scss）。

### `page` — 无限滚动分页

无限滚动分页：IntersectionObserver 观察 sentinel target，进入视口时把 url value 加上 page 参数（自动 +1）发起 GET，响应以 turbo-stream 追加下一页。

- 源码：`app/javascripts/stimulus/com/page.js`
- 注册：是
- 示例页：`/ui/stimulus/com/page`
- Targets：sentinel
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：initialize, sentinelTargetConnected, disconnect
- 复用样式：`box`, `has-text-centered`
- work 项目用例：`engine/rails_com/app/views/admin/_index_list.html+phone.erb:2`

最小用法：

```html
<div data-controller="page" data-page-url-value="/orders">
  <div data-page-target="sentinel" data-page="1" data-total="5"><span>加载更多</span></div>
</div>
```

项目内真实用法：

```erb
<div data-controller="page" data-page-url-value="<%= url_for(action: action_name) %>" class="has-page-grow">
```

> 备注：sentinel 进入视口即发起请求，需要后端返回 turbo-stream；示例用结构示意避免循环加载。

> 示例页以结构示意呈现（外部运行时依赖）。

### `player` — 媒体播放器

媒体播放器：继承 audio-player，connect 时同步 <audio>/<video> 时长与 progress target，toggle() 控制播放/暂停并切换封面旋转动画，cutTo() 切到 show value 指定的另一段媒体。

- 源码：`app/javascripts/stimulus/com/player.js`
- 注册：是
- 示例页：`/ui/stimulus/com/player`
- Targets：media, progress, cover, hide
- Values：show (String)
- Classes：—
- Outlets：—
- 方法：connect, toggle, play, cutTo, disconnect
- 复用样式：`animate-clockwise`, `box`, `button`, `image`, `is-small`
- 二开组件类：`animate-clockwise`
- work 项目用例：`engine/rails_cms/app/views/application/_player.html+phone.erb:1`

最小用法：

```html
<figure data-controller="player" class="box">
  <audio data-player-target="media" src="/demo.mp3"></audio>
  <progress data-player-target="progress" class="progress" value="0" max="100"></progress>
  <img data-player-target="cover" class="animate-clockwise">
  <button data-action="click->player#toggle" data-player-target="hide">播放</button>
</figure>
```

项目内真实用法：

```erb
<figure data-controller="player" class="box is-padding-less mt-3">
```

> 备注：需要真实媒体地址；.animate-clockwise 来自 bulma/animation/rotate.scss。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `preview` — 图片预览弹窗

图片预览弹窗：点击缩略图按 data-index 找到大图，给缩略图加 hover value 指定的类，并把图片写入 preview target；next / prev 前后翻页，hide 关闭 .modal.as-preview。

- 源码：`app/javascripts/stimulus/com/preview.js`
- 注册：是
- 示例页：`/ui/stimulus/com/preview`
- Targets：window, preview, image, position, title
- Values：hover (String)
- Classes：—
- Outlets：—
- 方法：show, current, next, prev, showTarget, hide
- 复用样式：`as-preview`, `images`, `modal-content`, `modal-next`, `modal-prev`, `box`, `button`, `image`, `is-large`, `modal`
- 二开组件类：`as-preview`, `images`, `modal-content`, `modal-next`, `modal-prev`
- work 项目用例：`engine/rails_com/app/views/application/_modal_image.html.erb:2`

最小用法：

```html
<div data-controller="preview">
  <div data-preview-target="window">
    <figure data-index="0" data-action="click->preview#show"><img src="thumb.jpg"></figure>
  </div>
  <div class="modal as-preview">
    <img data-preview-target="preview" src="thumb.jpg">
    <button data-action="click->preview#hide">关闭</button>
  </div>
</div>
```

项目内真实用法：

```erb
<div data-action="click->preview#hide" class="modal-background"></div>
<img data-preview-target="preview" ...>
```

> 备注：复用 .modal.as-preview / .images / .modal-prev / .modal-next（bulma/components/modal_ext.scss）。注意：show() 里的选择器写成 [data-index="..." 缺少右方括号，会抛 SyntaxError；修复为 [data-index="..."] 之后即可真正运行，因此文档站用结构示意。项目内多数页面把 controller 挂在更外层。

> 示例页以结构示意呈现（外部运行时依赖）。

### `print` — 打印 / 批量打印

打印：doPrint() 创建隐藏 iframe 加载 url value 并调用 print()；batchPrint() 先把所有勾选的 name value 复选框拼成 ids 参数，toggleAll() 全选。

- 源码：`app/javascripts/stimulus/com/print.js`
- 注册：是
- 示例页：`/ui/stimulus/com/print`
- Targets：—
- Values：url (String), name (String), hidden (Boolean)
- Classes：—
- Outlets：—
- 方法：doPrint, batchPrint, batchUrl, toggleAll
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_ship/app/views/ship/admin/items/_packable/_package_tr.html.erb:5`

最小用法：

```html
<button data-controller="print" data-print-url-value="/orders/1.pdf" data-action="click->print#doPrint">打印</button>
```

项目内真实用法：

```erb
<button data-controller="print" data-print-url-value="...">
```

> 备注：会打开隐藏 iframe 并调起打印对话框；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `qy-login` — 企业微信扫码登录

企业微信扫码登录：connect 时用 options value 初始化 WwLogin（默认 id=wx_reg、lang=zh），disconnect 时销毁。

- 源码：`app/javascripts/stimulus/com/qy-login.js`
- 注册：是
- 示例页：`/ui/stimulus/com/qy_login`
- Targets：—
- Values：options (Object)
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`box`
- work 项目用例：`engine/rails_wechat/app/views/wechat/qy_wechat/login.html.erb:7`

最小用法：

```html
<div data-controller="qy-login" data-qy-login-options-value='{"appid":"...","agentid":"..."}' id="wx_reg"></div>
```

项目内真实用法：

```erb
<div data-controller="qy-login" data-qy-login-options-value="...">
```

> 备注：依赖 window.WwLogin（企业微信登录 SDK），普通页面挂载会报错，示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `report` — 事件上报

极简上报组件：report() 调用继承来的 post(url value)，把当前操作作为一次 turbo-stream 请求发给服务端。

- 源码：`app/javascripts/stimulus/com/report.js`
- 注册：是
- 示例页：`/ui/stimulus/com/report`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：report
- 复用样式：`button`, `is-small`

最小用法：

```html
<button data-controller="report" data-report-url-value="/stats/report" data-action="click->report#report">上报</button>
```

> 备注：需要服务端提供接收 url；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `scroll-next` — 滚动到下一屏

滚动到下一个兄弟元素：next() 调用 nextElementSibling.scrollIntoView()，用于分屏引导页。content value 预留给业务侧传文案。

- 源码：`app/javascripts/stimulus/com/scroll-next.js`
- 注册：是
- 示例页：`/ui/stimulus/com/scroll_next`
- Targets：—
- Values：content (String)
- Classes：—
- Outlets：—
- 方法：next
- 复用样式：`scroll-item`, `box`, `button`, `is-small`
- 二开组件类：`scroll-item`

最小用法：

```html
<div data-controller="scroll-next" class="scroll-item">
  <button data-action="click->scroll-next#next">下一屏</button>
</div>
```

### `scroll` — 保留滚动位置

保留滚动位置：preserve() 记录最近一个 scrollTop > 0 的容器，等 turbo:render 后把新容器滚回原位置，避免 Turbo 渲染后跳回顶部。

- 源码：`app/javascripts/stimulus/com/scroll.js`
- 注册：是
- 示例页：`/ui/stimulus/com/scroll`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：preserve
- 复用样式：`box`
- work 项目用例：`engine/rails_factory/app/views/factory/productions/_dialog.html.erb:10`

最小用法：

```html
<div id="list" data-controller="scroll" data-action="click->scroll#preserve" style="overflow:auto">…</div>
```

项目内真实用法：

```erb
<div id="production_dialog" data-controller="scroll" ...>
```

### `search` — 搜索栏初始化

搜索栏初始化：输入框已有值时显示 cancel target、隐藏 filter target；connect 后移除自身 controller（避免 morph 重复绑定），cancel() 会去掉查询参数重新访问当前路径。

- 源码：`app/javascripts/stimulus/com/search.js`
- 注册：是
- 示例页：`/ui/stimulus/com/search`
- Targets：input, cancel, filter
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, clear, cancel
- 复用样式：`button`, `control`, `display-none`, `field`, `input`
- work 项目用例：`engine/rails_com/app/views/application/_filter_bar.html.erb:2`

最小用法：

```html
<div data-controller="search" class="field is-grouped">
  <input data-search-target="input" class="input" value="关键字">
  <button data-search-target="cancel" class="display-none">取消</button>
  <div data-search-target="filter">筛选</div>
</div>
```

项目内真实用法：

```erb
<div data-controller="search" class="field is-grouped mb-0 flex-grow-1">
```

> 备注：源码 connect 里 cancelTarget.addEventListener("click", this.cancel) 传的是未绑定 this 的方法引用，点击取消时 this 指向按钮而不是 controller；接入业务页面时需留意。

### `seats` — 选座计价

选座计价：choose() 收集 form target 里所有勾选的表单控件，把其父节点的 data-seat-no 拼成字符串写进 price target。seat value 可传入座位价格表。

- 源码：`app/javascripts/stimulus/com/seats.js`
- 注册：是
- 示例页：`/ui/stimulus/com/seats`
- Targets：price, form
- Values：seat (Object)
- Classes：—
- Outlets：—
- 方法：choose
- 复用样式：`box`, `checkbox`, `tags`
- work 项目用例：`engine/rails_event/app/views/eventual/plans/show.html.erb:2`

最小用法：

```html
<form data-controller="seats" data-seats-target="form">
  <label data-seat-no="A1"><input type="checkbox" data-action="change->seats#choose">A1</label>
  <span data-seats-target="price"></span>
</form>
```

项目内真实用法：

```erb
<div data-controller="seats" class="mt-3">
```

### `show` — 悬停显示操作

悬停显示操作项：connect 给元素绑定 mouseenter / mouseleave，切换 item targets 的 .visibility-hidden；toggle() 还可根据 checkbox 联动 check / hidden targets 与同名字段的禁用状态。

- 源码：`app/javascripts/stimulus/com/show.js`
- 注册：是
- 示例页：`/ui/stimulus/com/show`
- Targets：src, item, check, hidden
- Values：toggle (String)
- Classes：—
- Outlets：—
- 方法：connect, toggle, queryShow
- 复用样式：`is-fullwidth`, `table`, `tag`
- work 项目用例：`engine/rails_auth/app/views/auth/board/oauth_users/_index/_provider_item.html.erb:1`

最小用法：

```html
<tr data-controller="show">
  <span data-show-target="item" class="visibility-hidden">编辑</span>
</tr>
```

项目内真实用法：

```erb
<tr data-controller="show">
```

> 备注：项目里常与 tree / tr-actions 组合：data-controller="tree show tr-actions"。

### `showcase` — 商品橱窗

商品橱窗：鼠标移入缩略图时给它加 hover value 指定的类（默认 is-border），并把 window target 中相同 data-index 的大图 z-index 提到最前。

- 源码：`app/javascripts/stimulus/com/showcase.js`
- 注册：是
- 示例页：`/ui/stimulus/com/showcase`
- Targets：window, image
- Values：hover (String)
- Classes：—
- Outlets：—
- 方法：show
- 复用样式：`is-border`, `box`, `image`, `tag`, `tags`
- 二开组件类：`is-border`
- work 项目用例：`engine/rails_factory/app/views/application/_covers.html.erb:1`

最小用法：

```html
<div data-controller="showcase">
  <div data-showcase-target="window">
    <figure data-index="0"><img src="a.jpg"></figure><figure data-index="1"><img src="b.jpg"></figure>
  </div>
  <a data-index="0" data-action="mouseover->showcase#show">图 1</a>
</div>
```

项目内真实用法：

```erb
<div class="box" data-controller="showcase">
```

> 备注：hover 默认类 .is-border 来自 bulma/helpers/border_ext.scss。与 preview 一样，show() 里的 querySelector 选择器缺少右方括号，修复为 [data-index="..."] 后才能运行，示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `slide` — 横向轮播

横向轮播：继承 TouchController，支持触摸滑动 / 拖拽翻页，delay value > 0 时自动循环播放，dot target 同步指示点。复用 .slide / .slide-dot / .slide-next 样式。

- 源码：`app/javascripts/stimulus/com/slide.js`
- 注册：是
- 示例页：`/ui/stimulus/com/slide`
- Targets：container, dot
- Values：delay (Number)
- Classes：—
- Outlets：—
- 方法：connect, mode, start, move, end, going, rollback, shiftLeft, shiftRight, beenCurrent, beenCurrentAfter, toCurrent, toCurrentAfter, next, prev
- 复用样式：`is-active`, `slide`, `slide-dot`, `box`, `icon`, `image`
- 二开组件类：`is-active`, `slide`, `slide-dot`
- work 项目用例：`engine/rails_cms/app/views/application/_cms_carousels_circle.html.erb:1`

最小用法：

```html
<div data-controller="slide" data-slide-play-value="true" data-slide-circle-value="true" class="slide">
  <div class="slide-container" data-slide-target="container">
    <figure data-index="0" class="image is-active" data-action="touchmove->slide#move:passive touchend->slide#end:passive"><img src="a.jpg"></figure>
    <figure data-index="1" data-action="touchmove->slide#move:passive touchend->slide#end:passive"><img src="b.jpg"></figure>
  </div>
  <div class="slide-dot" data-slide-target="dot"><span class="icon"></span><span class="icon"></span></div>
</div>
```

项目内真实用法：

```erb
<div data-controller="slide" data-slide-play-value="true" data-slide-circle-value="true" class="slide">
```

> 备注：需要 container target；delay value 大于 0 才自动轮播。.slide 样式来自 bulma/expand/slide.scss。

### `slide-y` — 全屏纵向滑动

全屏纵向滑动（短视频式）：继承 slide，按纵向手势切换 figure 的 z-index 与 top/bottom，实现上下翻页。文档站保留了早期的 /ui/swipe 示例。

- 源码：`app/javascripts/stimulus/com/slide_y.js`
- 注册：是
- 示例页：`/ui/stimulus/com/slide_y`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, move, end, going, rollback, slidingToTop, slidingToBottom, resetIndex, beenCurrent, toCurrent, closeToTop, closeToBottom, awayFromBottom, awayFromTop, clearStyle
- 复用样式：`slide-y`
- 二开组件类：`slide-y`
- 未编译进 application.css：`slide-y`
- work 项目用例：`engine/rails_ui/app/views/ui/home/swipe.html.erb:1`

最小用法：

```html
<div data-controller="slide-y" data-slide-y-debug-value="false" class="slide-y">
  <figure data-action="touchmove->slide-y#move:passive touchend->slide-y#end:passive" data-index="0">
    <video src="01.mp4" controls></video>
  </figure>
</div>
```

项目内真实用法：

```erb
<div data-controller="slide-y" data-slide-y-debug-value="false" class="slide-y">
```

> 备注：.slide-y 的源码 bulma/expand/slide_y.scss 没有被 expand/_index.scss 转发，当前未编译进 application.css。完整例子见 /ui/swipe。

> 示例页以结构示意呈现（外部运行时依赖）。

### `sticky-bottom` — 吸底工具栏

吸底状态：IntersectionObserver 以父节点为 root 观察元素，当它没有完全进入视口（intersectionRatio < 1）时切上 .is-active，用于底部工具栏的吸底阴影。

- 源码：`app/javascripts/stimulus/com/sticky-bottom.js`
- 注册：是
- 示例页：`/ui/stimulus/com/sticky_bottom`
- Targets：order, children
- Values：threshold (Number), delay (Number)
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`as-bottom`, `is-active`, `is-sticky`, `box`
- 二开组件类：`as-bottom`, `is-active`, `is-sticky`

最小用法：

```html
<div data-controller="sticky-bottom" class="as-bottom is-sticky">底部工具栏</div>
```

> 备注：复用 .is-sticky / .as-bottom / .is-active（bulma/helpers/utils_ext.scss 与 tabs_ext.scss）。

### `swipe` — 侧滑操作

侧滑操作条：继承 TouchController，横向手势改变 open target 的宽度并平移整个元素，露出右侧操作区（微信式左滑删除）。

- 源码：`app/javascripts/stimulus/com/swipe.js`
- 注册：是
- 示例页：`/ui/stimulus/com/swipe`
- Targets：open
- Values：—
- Classes：—
- Outlets：—
- 方法：start, move, end
- 复用样式：`box`, `button`, `media`
- work 项目用例：`engine/rails_factory/app/views/factory/my/productions/_index/_custom.html.erb:1`

最小用法：

```html
<div class="media" data-controller="swipe" data-action="touchmove->swipe#move touchstart->swipe#start">
  <div data-swipe-target="open" class="button is-danger">删除</div>
</div>
```

项目内真实用法：

```erb
<div class="media" data-controller="swipe" data-action="touchmove->swipe#left touchstart->swipe#start">
```

> 备注：依赖触摸事件（targetTouches），桌面鼠标无法触发，示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `switch` — 显隐切换

显隐切换：toggle() 给所有 src targets 切换 .display-none，适合一对「列表 / 详情」或「编辑 / 预览」区域。

- 源码：`app/javascripts/stimulus/com/switch.js`
- 注册：是
- 示例页：`/ui/stimulus/com/switch`
- Targets：src
- Values：—
- Classes：—
- Outlets：—
- 方法：toggle
- 复用样式：`box`, `button`, `display-none`, `is-narrow`, `is-small`, `level`
- work 项目用例：`engine/rails_com/app/views/application/_index_actions.html.erb:1`

最小用法：

```html
<nav data-controller="switch" class="level box is-narrow">
  <button data-action="click->switch#toggle">切换</button>
  <div data-switch-target="src" class="display-none">隐藏区域</div>
</nav>
```

项目内真实用法：

```erb
<nav data-controller="switch" class="level box is-narrow">
```

### `tabs` — 底部标签栏

底部 TabBar 的点击反馈：给每个子项绑定 click，把 svg use 换成 rotate-right 图标并加 .animate-clockwise 旋转，配合 .tabs.as-bottom 使用。

- 源码：`app/javascripts/stimulus/com/tabs.js`
- 注册：是
- 示例页：`/ui/stimulus/com/tabs`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`as-bottom`, `is-active`, `icon`, `is-fullwidth`, `tabs`
- 二开组件类：`as-bottom`, `is-active`
- work 项目用例：`engine/rails_com/app/views/our/home/_index/_tab_bar.html.erb:1`

最小用法：

```html
<div data-controller="tabs" class="tabs as-bottom">
  <a class="is-active"><svg class="icon"><use href="#home"></use></svg><span>首页</span></a>
</div>
```

项目内真实用法：

```erb
<div data-controller="tabs" class="tabs as-bottom">
```

> 备注：子项里必须有 <svg><use href="#..."></use></svg>，点击才会生效；.tabs.as-bottom 来自 bulma/components/tabs_ext.scss。

### `time` — 时间本地化

时间本地化：把 <time> 的文本或 data-value 里的 ISO 时间，按浏览器时区格式化（默认 YYYY-MM-DD HH:mm，data-format="human" 为带秒格式）；传 locale value 时改用 Intl.DateTimeFormat 预设。处理后移除自身 controller 防止重复格式化。

- 源码：`app/javascripts/stimulus/com/time.js`
- 注册：是
- 示例页：`/ui/stimulus/com/time`
- Targets：—
- Values：localized (Boolean), locale (String)
- Classes：—
- Outlets：—
- 方法：connect, parse
- 复用样式：`is-narrow`, `table`
- work 项目用例：`engine/rails_attend/app/views/attend/admin/absences/_index_tbody.html.erb:4`

最小用法：

```html
<time data-controller="time">2026-12-02T15:04:05+08:00</time>
<time data-controller="time" data-format="human" data-value="2026-12-02T15:04:05+08:00"></time>
```

项目内真实用法：

```erb
<p><time data-controller="time"><%= model.start_at.to_s(:iso8601) %></time></p>
```

> 备注：项目内使用频率最高（全库 500+ 处）；依赖 dayjs，预设表在 com/time.js 内。

### `time-count` — 时长 / 倒计时

时长计时：以 time value 为基准，每秒刷新 element.textContent，正计时或倒计时均可；diff value 可指定只显示某些单位（年/月/日/时/分/秒）。

- 源码：`app/javascripts/stimulus/com/time-count.js`
- 注册：是
- 示例页：`/ui/stimulus/com/time_count`
- Targets：—
- Values：time (String), diff (Array)
- Classes：—
- Outlets：—
- 方法：connect, disconnect, count
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/job/panel/home/_process_tbody.html.erb:15`

最小用法：

```html
<span data-controller="time-count" data-time-count-time-value="2027-01-01T00:00:00+08:00"></span>
```

项目内真实用法：

```erb
<span data-controller="time-count" data-time-count-time-value="<%= model.created_at.to_fs(:iso8601) %>">
```

> 备注：依赖 dayjs + duration 插件；diff value 是 JSON 数组，属性用单引号包裹。

### `tr-actions` — 表格行操作列

表格行操作列：读取 data value（含 position / title / icon / href / action / method / confirm 等），用 template_tr_action / template_tr_link 两个 <template> 克隆出按钮或链接，追加成一个带 visibility-hidden 的 td。

- 源码：`app/javascripts/stimulus/com/tr-actions.js`
- 注册：是
- 示例页：`/ui/stimulus/com/tr_actions`
- Targets：—
- Values：action (String), link (String), data (Array)
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`button_to`, `button`, `table`
- 二开组件类：`button_to`
- work 项目用例：`engine/rails_crm/app/views/crm/panel/sources/_index_tr.html.erb:15`

最小用法：

```html
<tr data-controller="tr-actions" data-tr-actions-data-value='[{"position":1,"title":"编辑","href":"/edit"}]'></tr>
```

项目内真实用法：

```erb
controller: 'tree show tr-actions',
```

> 备注：connect 即依赖 #template_tr_action / #template_tr_link，缺失会报错；常与 tree / show 组合使用。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `tree` — 树形表格折叠

树形表格折叠：collapse / expand 按 data-depth 前缀隐藏或显示后续兄弟行，并用 SvgController.changeSvg 把箭头在 caret-right / caret-down 间切换，同时改写 data-action 实现状态翻转。

- 源码：`app/javascripts/stimulus/com/tree.js`
- 注册：是
- 示例页：`/ui/stimulus/com/tree`
- Targets：item
- Values：—
- Classes：—
- Outlets：—
- 方法：collapse, expand
- 复用样式：`icon`, `is-narrow`, `table`
- work 项目用例：`engine/rails_org/app/views/org/admin/organs/_index_tr.html.erb:1`

最小用法：

```html
<tr data-controller="tree" data-tree-target="item" data-depth="1">
  <td><a data-action="click->tree#collapse"><svg><use href="#caret-down"></use></svg></a>父节点</td>
</tr>
<tr data-depth="1-2"><td>子节点</td></tr>
```

项目内真实用法：

```erb
<tr ... data-controller="tree show" data-tree-target="item">
```

> 备注：行必须带 data-depth 且层级以前缀表示；箭头按钮里要有 <use> 元素。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `tree-remote` — 远端树形表格

远端加载的树形表格：hide value 为真时 collapseDirect() 移除所有同前缀的后续行；collapse() 删除子行并清空 checkbox 里的 expand 字段，expand() 改写 data-action 交给服务端 turbo-stream 重新插入子行。

- 源码：`app/javascripts/stimulus/com/tree_remote.js`
- 注册：是
- 示例页：`/ui/stimulus/com/tree_remote`
- Targets：item, checkbox
- Values：hide (Boolean)
- Classes：—
- Outlets：—
- 方法：connect, collapseDirect, collapseCheckbox, collapse, expand, disableLink
- 复用样式：`icon`, `is-narrow`, `table`
- work 项目用例：`engine/rails_com/app/views/meta/panel/base/_meta_controller.html.erb:1`

最小用法：

```html
<tr data-controller="tree-remote" data-tree-remote-target="item" id="node_1">
  <td><a data-action="click->tree-remote#collapse"><svg><use href="#caret-down"></use></svg></a>节点</td>
</tr>
```

项目内真实用法：

```erb
<tr ... data-controller="tree-remote" data-tree-remote-target="item">
```

> 备注：expand 只切换图标与 data-action，真正的子行由服务端 turbo-stream 返回；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `video` — 媒体自动播放

视频/音频自动播放兜底：connect 时对带 autoplay 的媒体调用 play()，disconnect 时移除媒体节点释放资源；playNext() 调用继承来的 playAnd 切换到下一段。

- 源码：`app/javascripts/stimulus/com/video.js`
- 注册：是
- 示例页：`/ui/stimulus/com/video`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, disconnect, enableLink, playNext
- 复用样式：`box`, `button`, `is-small`

最小用法：

```html
<div data-controller="video">
  <video autoplay="autoplay" src="demo.mp4"></video>
</div>
```

> 备注：浏览器自动播放策略要求 muted；disconnect 会移除 <video>/<audio>，示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `visit` — 声明式跳转

声明式跳转：connect 时按 values 组合执行——frame value 走 turbo-frame 的 modal.visit；method 非 GET 时发带 CSRF 的请求；later value 延时跳转；其余直接 Turbo.visit(url)。连接后移除自身节点。

- 源码：`app/javascripts/stimulus/com/visit.js`
- 注册：是
- 示例页：`/ui/stimulus/com/visit`
- Targets：—
- Values：url (String), frame (String), reload (Boolean), method (String), params (Object), later (Number), modal (String), headers (Object)
- Classes：—
- Outlets：—
- 方法：connect, addEvent, topVisit, laterVisit, visit, replaceAction
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/board/home/direct.html.erb:1`

最小用法：

```html
<div data-controller="visit" data-visit-url-value="/orders/1"></div>
```

项目内真实用法：

```erb
<div data-controller="visit" data-visit-url-value="<%= url %>"></div>
```

> 备注：connect 即 Turbo.visit，文档页不能真的挂载，否则会被重定向；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `sortable` — 拖拽排序

拖拽排序：用 SortableJS 初始化，handle value 指定拖拽把手（默认 .is-drawable）；拖动结束后把 old_index / new_index 以及相邻元素的 id 组成 JSON，PATCH 到子项 data-url 指定的地址。

- 源码：`app/javascripts/stimulus/com/sortable.js`
- 注册：是
- 示例页：`/ui/stimulus/com/sortable`
- Targets：—
- Values：handle (String)
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`is-drawable`, `box`
- 二开组件类：`is-drawable`
- work 项目用例：`engine/rails_bench/app/views/bench/admin/tasks/index.html.erb:3`

最小用法：

```html
<div data-controller="sortable">
  <div data-id="1" data-url="/tasks/1/position"><span class="is-drawable">⠿</span>任务一</div>
</div>
```

项目内真实用法：

```erb
<div data-controller="sortable">
```

> 备注：.is-drawable 来自 bulma/helpers/drawable_ext.scss，拖拽占位样式是 bulma/expand/sortable.scss 的 .sortable-ghost。真实环境请给子项 data-url，否则拖动结束的 PATCH 会失败。

### `sort` — 拖拽排序（别名）

sortable 的第二个注册名（同一个 SortableController）：项目里在嵌套列表上用 data-controller="sort"，与外层 sortable 分开挂载，避免父子列表共用一个排序实例。

- 源码：`app/javascripts/stimulus/com/sortable.js`
- 注册：是
- 示例页：`/ui/stimulus/com/sort`
- Targets：—
- Values：handle (String)
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`is-drawable`, `box`
- 二开组件类：`is-drawable`
- work 项目用例：`engine/rails_bench/app/views/bench/admin/tasks/_project/_project_task.html.erb:4`

最小用法：

```html
<div data-controller="sort" class="pl-4">
  <div data-id="9" data-url="/tasks/9/position"><span class="is-drawable">⠿</span>子任务</div>
</div>
```

项目内真实用法：

```erb
<div data-controller="sort" class="pl-4">
```

> 备注：com.js 里把 ./com/sortable 注册了两次：sortable 与 sort，行为完全一致。

## 表单组件 form

表单增强：校验、联动、上传、自动补全、SSE 等，随 application.js 默认注册。

### `amap` — 高德地图选点

高德地图选点：connect 时设置安全密钥并用 AMapLoader 加载 2.0 SDK，初始化地图、AutoComplete、PlaceSearch、Geocoder，选点后把 POINT(lng lat) 写进 input target、把逆地理编码结果写进 address targets。

- 源码：`app/javascripts/stimulus/form/amap.js`
- 注册：是
- 示例页：`/ui/stimulus/form/amap`
- Targets：container, input, address
- Values：key (String), code (String), geo (Object), auto (Boolean)
- Classes：—
- Outlets：—
- 方法：connect, loadAMap
- 复用样式：`box`, `input`
- work 项目用例：`engine/rails_com/app/views/inline_form/_geo_select.html.erb:4`

最小用法：

```html
<div data-controller="amap" data-amap-key-value="KEY" data-amap-code-value="SECURITY_CODE">
  <div data-amap-target="container" style="height:320px"></div>
  <input data-amap-target="input" name="geo">
  <input data-amap-target="address" name="address">
  <input id="tipinput" placeholder="搜索地点">
</div>
```

项目内真实用法：

```erb
data-controller="amap"
```

> 备注：宿主页面需先引入 https://webapi.amap.com/loader.js（见 org/panel/organs/_head_extra_js），并提供 key / code；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `assign` — 字段赋值

把当前输入框的值同步写入 goal value 指定的元素（一般是隐藏字段），常用于把「显示用输入框」映射到「提交用字段」。

- 源码：`app/javascripts/stimulus/form/assign.js`
- 注册：是
- 示例页：`/ui/stimulus/form/assign`
- Targets：—
- Values：goal (String)
- Classes：—
- Outlets：—
- 方法：commit
- 复用样式：`box`, `input`, `label`

最小用法：

```html
<input data-controller="assign" data-assign-goal-value="target_id" data-action="input->assign#commit">
<input type="hidden" id="target_id" name="record[value]">
```

### `button-to` — 提交前字段映射

提交前按 mappings value 把页面上其它输入框的值拷贝进表单字段，例如验证码表单提交时把身份信息一并带上。

- 源码：`app/javascripts/stimulus/form/button-to.js`
- 注册：是
- 示例页：`/ui/stimulus/form/button_to`
- Targets：—
- Values：mappings (Object)
- Classes：—
- Outlets：—
- 方法：connect, submit
- 复用样式：`box`, `button`, `input`
- work 项目用例：`engine/rails_auth/app/views/auth/passwords/_new_form.html.erb:20`

最小用法：

```html
<form data-controller="button-to" data-button-to-mappings-value='{"identity":"identity_input"}'>
  <input type="hidden" name="identity">
  <button type="submit">提交</button>
</form>
```

项目内真实用法：

```erb
form: { id: 'verify_token', data: { controller: 'button-to', button_to_mappings_value: { identity: 'identity' }.to_json } }
```

### `check` — 批量勾选

批量勾选：all target 是全选复选框，toggleAll() 勾选/取消所有子项并同步提交表单里的 ids[] 隐藏字段；computeDisplay() 根据已选数量维护全选框的 indeterminate 与「已选择 N」文案。

- 源码：`app/javascripts/stimulus/form/check.js`
- 注册：是
- 示例页：`/ui/stimulus/form/check`
- Targets：all
- Values：container (String), range (String), total (String), ids (String), forms (String)
- Classes：—
- Outlets：—
- 方法：connect, toggleAll, showCommits, hiddenCommits, updateDisplay, computeDisplay
- 复用样式：`divider`, `box`, `checkbox`, `tag`
- 二开组件类：`divider`
- work 项目用例：`engine/rails_com/app/views/com/panel/errs/_index_thead.html.erb:1`

最小用法：

```html
<div id="batch" data-controller="check" data-check-container-value="batch">
  <input type="checkbox" data-check-target="all" value="item" data-action="change->check#toggleAll">
  <input type="checkbox" name="item[1]" value="1">
  <span id="check_total"></span>
</div>
```

项目内真实用法：

```erb
<th id="xxd" data-controller="check">
```

> 备注：all target 的 value 是子项 name 的前缀；挂载元素必须有 id。ids[] 会被追加到 form.button_to 里。

### `coeff` — 单价数量联动

单价 × 数量 = 总价三向联动：改单价或数量重算总价，改总价反算单价。三个输入框分别用 single / quantity / total target 标记。

- 源码：`app/javascripts/stimulus/form/coeff.js`
- 注册：是
- 示例页：`/ui/stimulus/form/coeff`
- Targets：quantity, total, single
- Values：—
- Classes：—
- Outlets：—
- 方法：updateSingle, updateQuantity, updateTotal
- 复用样式：`has-addons`, `box`, `button`, `control`, `field`, `input`
- 二开组件类：`has-addons`
- work 项目用例：`engine/rails_finance/app/views/finance/admin/budgets/_item_form.html.erb:1`

最小用法：

```html
<div data-controller="coeff">
  <input data-coeff-target="quantity" value="2" data-action="input->coeff#updateQuantity">
  <input data-coeff-target="single" value="12.5" data-action="input->coeff#updateSingle">
  <input data-coeff-target="total" data-action="input->coeff#updateTotal">
</div>
```

项目内真实用法：

```erb
<div class="field is-horizontal" data-controller="coeff field" data-field-index-value="<%= ef.index %>">
```

### `color-range` — 主题色拾取

主题色拾取器：三个 range（hue / saturation / lightness）联动，动态给饱和度、亮度滑块写渐变背景，并把 --admin-menu / --admin-menu-darker 两个 CSS 变量写到 id value 指定的元素上。

- 源码：`app/javascripts/stimulus/form/color-range.js`
- 注册：是
- 示例页：`/ui/stimulus/form/color_range`
- Targets：hue, saturation, lightness
- Values：id (String)
- Classes：—
- Outlets：—
- 方法：hue, saturation, lightness, changeAll
- 复用样式：`color-input`, `box`, `is-fullwidth`, `label`
- 二开组件类：`color-input`
- work 项目用例：`engine/rails_ui/app/views/application/_input_color_range.html.erb:2`

最小用法：

```html
<div data-controller="color-range" data-color-range-id-value="admin_menu" class="color-input">
  <input type="range" data-color-range-target="hue" data-action="input->color-range#hue">
  <input type="range" data-color-range-target="saturation" data-action="input->color-range#saturation">
  <input type="range" data-color-range-target="lightness" data-action="input->color-range#lightness">
</div>
```

项目内真实用法：

```erb
<%= f.range_field :hue, min: 0, max: 360, data: { color_range_target: 'hue', action: 'color-range#hue' } %>
```

> 备注：复用 .color-input（bulma/expand/color-input.scss）。项目内的 partial 外层还挂了未注册的 text-range，文档站这里把 controller 直接挂在滑块容器上。

### `datetime` — 日期多参数拆分

把 <input type="date"> 的值拆成 Rails 多参数风格的 (1i)/(2i)/(3i) 隐藏字段，便于后端用 compose_date 之类的逻辑接收。

- 源码：`app/javascripts/stimulus/form/datetime.js`
- 注册：是
- 示例页：`/ui/stimulus/form/datetime`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：default, append
- 复用样式：`box`, `input`, `label`
- work 项目用例：`engine/rails_attend/app/views/attend/me/absences/_new_form.html.erb:1`

最小用法：

```html
<form data-controller="datetime">
  <input type="date" name="record(started_at)(date)" data-action="change->datetime#default">
</form>
```

项目内真实用法：

```erb
<%= form_with ..., data: { controller: 'datetime' } do |f| %>
```

### `enter` — 启用 / 禁用输入

启用 / 禁用：open() 把挂载元素内所有 input 解禁，close() 全部禁用。常与 field（嵌套表单行）组合，做「编辑这一行」的开关。

- 源码：`app/javascripts/stimulus/form/enter.js`
- 注册：是
- 示例页：`/ui/stimulus/form/enter`
- Targets：input
- Values：index (Number), label (Boolean)
- Classes：—
- Outlets：—
- 方法：open, close
- 复用样式：`buttons`, `box`, `button`, `input`, `is-small`
- 二开组件类：`buttons`
- work 项目用例：`engine/rails_trade/app/views/admin/_common_wallet_form.html.erb:2`

最小用法：

```html
<div data-controller="enter">
  <input disabled>
  <button data-action="click->enter#open">编辑</button>
  <button data-action="click->enter#close">锁定</button>
</div>
```

项目内真实用法：

```erb
<div class="field is-horizontal" data-controller="enter">
```

### `equal` — 取最大值 / 时间顺延

保持最大值 / 时间顺延：update() 在输入值超过 goal target 时把 goal 同步为新值；updateTime() 按 plus value（dayjs duration 对象）给目标时间加上一段时长，且只在 goal 还是默认值时生效。

- 源码：`app/javascripts/stimulus/form/equal.js`
- 注册：是
- 示例页：`/ui/stimulus/form/equal`
- Targets：goal
- Values：plus (Object)
- Classes：—
- Outlets：—
- 方法：update, updateTime
- 复用样式：`box`, `input`, `label`
- work 项目用例：`engine/rails_factory/app/views/factory/admin/taxon_components/_new_modal_form.html.erb:1`

最小用法：

```html
<form data-controller="equal">
  <input data-action="change->equal#update">
  <input data-equal-target="goal">
</form>
```

项目内真实用法：

```erb
<%= form_with ..., data: { controller: 'equal' } do |f| %>
```

### `field` — 嵌套表单行

嵌套表单行：add() 克隆当前行、清空 label、把 name/id 里的 [index] 换成新的中间序号并插入下一行；remove() 在存在隐藏 id 字段时补一个 _destroy=1 再移除本行。

- 源码：`app/javascripts/stimulus/form/field.js`
- 注册：是
- 示例页：`/ui/stimulus/form/field`
- Targets：—
- Values：index (Number), label (String), body (String)
- Classes：—
- Outlets：—
- 方法：add, remove
- 复用样式：`box`, `button`, `field`, `input`, `is-small`, `label`
- work 项目用例：`engine/rails_com/app/views/statis/panel/configs/_form.html.erb:6`

最小用法：

```html
<div data-controller="field" data-field-index-value="0" class="field is-horizontal">
  <input name="items[0][name]">
  <button data-action="click->field#add">+</button>
  <button data-action="click->field#remove">-</button>
</div>
```

项目内真实用法：

```erb
<div data-controller="field" data-field-index-value="<%= index %>" class="field is-horizontal">
```

### `filter-input` — 筛选表单

筛选表单增强（继承 search-input）：submit() 提交前清掉同名的旧隐藏字段，submitButton() 只保留 data-item 列出的字段，confirm() 在两个日期都填好时自动提交日期区间筛选。

- 源码：`app/javascripts/stimulus/form/filter-input.js`
- 注册：是
- 示例页：`/ui/stimulus/form/filter_input`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：submit, submitButton, confirm
- 复用样式：`box`, `button`, `field`, `input`, `is-small`
- work 项目用例：`engine/rails_com/app/views/filter_form/_filter_default_datetime.html.erb:1`

最小用法：

```html
<div data-controller="filter-input" class="field-body">
  <input data-filter-input-target="input" name="created_at-gte" type="datetime-local">
  <input data-filter-input-target="input" name="created_at-lte" type="datetime-local">
  <button data-filter-input-target="submit">确定</button>
</div>
```

项目内真实用法：

```erb
<div data-controller="filter-input" class="field-body">
```

> 备注：继承自 search-input，connect 会为 input target 绑定输入即提交，需要真实筛选接口；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `former` — 跨表单提交

提交别处的表单：submit() 用 id value 找到指定 form，把它的 FormData POST 到 BaseController 的 url value（按 turbo-stream 响应处理）。

- 源码：`app/javascripts/stimulus/form/former.js`
- 注册：是
- 示例页：`/ui/stimulus/form/former`
- Targets：—
- Values：id (String), url (String)
- Classes：—
- Outlets：—
- 方法：submit
- 复用样式：`button`, `is-small`

最小用法：

```html
<button data-controller="former" data-former-id-value="search_form" data-former-url-value="/search"
          data-action="click->former#submit">提交另一个表单</button>
```

> 备注：需要 formPost 的目标接口；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `indeterminate` — 半选复选框

半选状态：connect 时若 partial value 为真，把挂载的复选框设为 indeterminate，用于「部分选中」的全选框。

- 源码：`app/javascripts/stimulus/form/indeterminate.js`
- 注册：是
- 示例页：`/ui/stimulus/form/indeterminate`
- Targets：—
- Values：partial (Boolean)
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`, `checkbox`
- work 项目用例：`engine/rails_trade/app/views/trade/my/carts/_show_thead.html.erb:3`

最小用法：

```html
<input type="checkbox" data-controller="indeterminate" data-indeterminate-partial-value="true">
```

项目内真实用法：

```erb
data: { controller: 'indeterminate', indeterminate_partial_value: @cart.partly_checked? }
```

### `form` — 表单校验提示

表单校验助手：connect 处理 enterKeyHint="next" 的回车跳到下一控件、按 visible value 控制提交按钮；invalid->form#notice 显示本地化的错误提示，input->form#clear 恢复，tip() 标出被改动字段，filter() 提交前禁用空字段。

- 源码：`app/javascripts/stimulus/form/form.js`
- 注册：是
- 示例页：`/ui/stimulus/form/form`
- Targets：—
- Values：css (String), visible (Number)
- Classes：—
- Outlets：—
- 方法：connect, defaultValid, defaultClear, check, clear, notice, tip, filter, focusEnd, reset, uncheck, submit
- 复用样式：`box`, `button`, `control`, `field`, `input`, `label`
- work 项目用例：`engine/rails_auth/app/views/auth/sessions/token_new.html.erb:5`

最小用法：

```html
<form data-controller="form">
  <input required type="email" data-label="邮箱"
         data-action="invalid->form#notice input->form#clear change->form#tip">
  <button type="submit">提交</button>
</form>
```

项目内真实用法：

```erb
<div data-controller="form">
```

### `input` — 输入框动作集

输入框/复选框通用动作：check() 反选并自动提交、checkedSubmit() 勾选即提交、form()/filter() 有值才提交、link() 用 GET 把值发给后端、blank() 聚焦时清空并在失焦时恢复、remove() 移除自身。

- 源码：`app/javascripts/stimulus/form/input.js`
- 注册：是
- 示例页：`/ui/stimulus/form/input`
- Targets：checkbox
- Values：force (Boolean)
- Classes：—
- Outlets：—
- 方法：check, checkedSubmit, submit, toggle, link, form, filter, remove, blank, restoreLastValue
- 复用样式：`box`, `input`
- work 项目用例：`engine/rails_auth/app/views/auth/panel/users/_invite/_index_tbody.html.erb:13`

最小用法：

```html
<input class="input" data-controller="input" data-action="focus->input#blank" value="聚焦清空">
<label data-controller="input" data-action="click->input#check"><input data-input-target="checkbox" type="checkbox"></label>
```

项目内真实用法：

```erb
<%= form_with ..., data: { controller: 'input' } do |f| %>
```

> 备注：项目内最常以 form_with 的 data: { controller: "input" } 形式出现（160+ 处）。

### `input-clone` — 复制输入行

复制输入框：add() 克隆 template target、清空其中的 input/textarea 并聚焦第一个；remove() 删除当前行。适合动态添加多条备注。

- 源码：`app/javascripts/stimulus/form/input-clone.js`
- 注册：是
- 示例页：`/ui/stimulus/form/input_clone`
- Targets：template
- Values：—
- Classes：—
- Outlets：—
- 方法：add, remove
- 复用样式：`has-addons`, `box`, `button`, `control`, `field`, `input`, `is-small`
- 二开组件类：`has-addons`

最小用法：

```html
<div data-controller="input-clone">
  <div data-input-clone-target="template"><input name="note[]"><button data-action="click->input-clone#remove">-</button></div>
  <button data-action="click->input-clone#add">添加</button>
</div>
```

### `input-select` — 点选即提交

点选即提交：select() 把 data-value 写入 input target 并立即 requestSubmit() 所在表单，常配合 .panel 构成的候选列表使用。

- 源码：`app/javascripts/stimulus/form/input-select.js`
- 注册：是
- 示例页：`/ui/stimulus/form/input_select`
- Targets：input
- Values：—
- Classes：—
- Outlets：—
- 方法：select
- 复用样式：`is-border`, `panel-block`, `panel`
- 二开组件类：`is-border`, `panel-block`
- work 项目用例：`engine/rails_com/app/views/inline_form/_select_enum.html+phone.erb:1`

最小用法：

```html
<div data-controller="input-select" class="panel is-border">
  <input type="hidden" data-input-select-target="input" name="enum">
  <a data-value="draft" data-action="click->input-select#select">草稿</a>
</div>
```

项目内真实用法：

```erb
<div data-controller="input-select" class="panel is-fullwidth">
```

> 备注：select() 会 requestSubmit()，需要真实 form；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `keyboard` — 自定义数字键盘

自定义数字键盘：enter()/zeroEnter() 累加数字，dot() 加小数点，backspace() 退格；digit value 限制小数位，输入有效数字后解除 submit target 的禁用。

- 源码：`app/javascripts/stimulus/form/keyboard.js`
- 注册：是
- 示例页：`/ui/stimulus/form/keyboard`
- Targets：submit
- Values：id (String), dot (String), digit (Number)
- Classes：—
- Outlets：—
- 方法：enter, zeroEnter, dot, backspace
- 复用样式：`height-1x`, `keyboard-button`, `keyboard-item`, `keyboard-left`, `keyboard-right`, `number_keyboard`, `width-1x`, `box`, `button`, `input`
- 二开组件类：`height-1x`, `keyboard-button`, `keyboard-item`, `keyboard-left`, `keyboard-right`, `number_keyboard`, `width-1x`
- work 项目用例：`engine/rails_trade/app/views/application/_keyboard_form.html+phone.erb:2`

最小用法：

```html
<div data-controller="keyboard" data-keyboard-id-value="amount" data-keyboard-dot-value="dot_flag">
  <input id="amount" readonly><span id="dot_flag" class="invisible"></span>
  <div class="number_keyboard"><div class="keyboard-button" data-action="click->keyboard#enter">1</div></div>
  <button data-keyboard-target="submit" disabled>确定</button>
</div>
```

项目内真实用法：

```erb
data-controller="keyboard"
```

> 备注：复用 .number_keyboard 一整套类（bulma/expand/number_keyboard.scss，也是 wxpay.scss 唯一引入的文件）。

### `modify` — 数值步进器

步进器：plus()/minus() 按 step value（默认取 input.step）增减 input target 并派发 change；submit value 为真时自动提交；total + quantity values 可同时计算可分配份数。

- 源码：`app/javascripts/stimulus/form/modify.js`
- 注册：是
- 示例页：`/ui/stimulus/form/modify`
- Targets：input
- Values：step (Number), submit (Boolean), total (Number), quantity (String)
- Classes：—
- Outlets：—
- 方法：plus, minus, divide, doDivide
- 复用样式：`has-addons`, `box`, `button`, `control`, `field`, `input`
- 二开组件类：`has-addons`
- work 项目用例：`engine/rails_ship/app/views/ship/my/box_entrusts/_sell/_form.html+phone.erb:8`

最小用法：

```html
<div data-controller="modify" data-modify-step-value="1">
  <button data-action="click->modify#minus">-</button>
  <input data-modify-target="input" value="1">
  <button data-action="click->modify#plus">+</button>
</div>
```

项目内真实用法：

```erb
<div data-controller="modify" class="weui-cell__bd ...">
```

### `picker` — 弹窗选值

弹窗选值：confirmValue() 把 input value 写入 id value 指定的输入框，然后移除 modal outlet 元素；clear() 清掉指定节点之后的所有兄弟节点（级联选择器清空下级）。

- 源码：`app/javascripts/stimulus/form/picker.js`
- 注册：是
- 示例页：`/ui/stimulus/form/picker`
- Targets：—
- Values：id (String), input (String)
- Classes：—
- Outlets：modal
- 方法：confirmValue, clear
- 复用样式：`box`, `button`, `input`, `is-small`

最小用法：

```html
<a data-controller="picker" data-picker-id-value="organ_id" data-picker-input-value="研发部"
     data-picker-modal-outlet="#modal" data-action="click->picker#confirmValue">选择</a>
```

> 备注：依赖 Stimulus modal outlet（data-picker-modal-outlet）；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `picture` — 图片直传预览

ActiveStorage 直传图片：upload() 逐个文件做本地预览并创建 DirectUploadController 直传，previewUrl() 克隆 preview target 生成缩略图，hiddenIcon() 隐藏上传图标，removePreview() 移除预览并恢复 file input。

- 源码：`app/javascripts/stimulus/form/picture.js`
- 注册：是
- 示例页：`/ui/stimulus/form/picture`
- Targets：src, filename, preview, upload, icon
- Values：—
- Classes：—
- Outlets：—
- 方法：upload, previewFile, previewUrl, hiddenIcon, removePreview
- 复用样式：`file-cta`, `file-label`, `is-boxed`, `picture`, `picture-preview`, `box`, `display-none`, `file`, `tag`
- 二开组件类：`file-cta`, `file-label`, `is-boxed`, `picture`, `picture-preview`
- work 项目用例：`engine/rails_com/app/views/com/attachments/_file_upload_one.html+phone.erb:1`

最小用法：

```html
<div data-controller="picture" class="picture">
  <div class="file"><input type="file" data-action="change->picture#upload"></div>
  <div data-picture-target="preview" class="picture-preview display-none"><img></div>
  <button data-picture-target="upload" class="file-cta">上传</button>
  <input data-picture-target="icon" class="invisible">
</div>
```

项目内真实用法：

```erb
<div data-controller="picture" class="picture">
```

> 备注：复用 .picture / .picture-preview（bulma/expand/picture.scss）与 Bulma .file.is-boxed；upload 需要 ActiveStorage 直传接口与表单里的 commit 按钮，示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `picture-select` — 图库选图

从图库选图：select() 用 data-value 生成隐藏字段插到 id value 指定元素前，移除 #modal，并调用同页 picture controller 的 previewUrl() 显示所选图片。

- 源码：`app/javascripts/stimulus/form/picture-select.js`
- 注册：是
- 示例页：`/ui/stimulus/form/picture_select`
- Targets：—
- Values：id (String), input (String)
- Classes：—
- Outlets：—
- 方法：select
- 复用样式：`box`, `button`, `input`, `is-small`
- work 项目用例：`engine/rails_factory/app/views/factory/admin/logos/_search.html.erb:2`

最小用法：

```html
<a data-controller="picture-select" data-picture-select-id-value="cover_id" data-value="12"
     data-url="/covers/12.png" data-action="click->picture-select#select">选用</a>
```

项目内真实用法：

```erb
data-controller="picture-select"
```

> 备注：select() 会查找同页的 picture controller 生成预览，需要完整的图库弹窗结构；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `qq-map` — 腾讯地图选点

腾讯地图选点：connect 先取浏览器定位（失败时用 geo value 或北京坐标），初始化 TMap 地图与可拖拽 marker；doSelected() 把 locationPicker 返回的经纬度 / POI 名称写进一组按 name + index 命名的隐藏字段。

- 源码：`app/javascripts/stimulus/form/qq-map.js`
- 注册：是
- 示例页：`/ui/stimulus/form/qq_map`
- Targets：load, map
- Values：name (String), index (Number), key (String), geo (Object)
- Classes：—
- Outlets：—
- 方法：connect, selected, select, doSelected
- 复用样式：`box`, `input`
- work 项目用例：`engine/rails_ship/app/views/ship/my/ways/_select/_tab_bar.html.erb:1`

最小用法：

```html
<div data-controller="qq-map" data-qq-map-id-value="qq-map" data-qq-map-name-value="address" data-qq-map-key-value="KEY">
  <div data-qq-map-target="map" style="height:320px"></div>
</div>
```

项目内真实用法：

```erb
<div class="weui-tabbar ..." data-controller="qq-map" data-qq-map-id-value="qq-map">
```

> 备注：宿主页面需引入腾讯地图 JS（TMap）与定位权限；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `search-input` — 即时搜索框

搜索框即时提交：input target 输入时按 url value 用 POST 发给后端（turbo-stream），没有 url 时直接 requestSubmit；中文输入法用 compositionstart/compositionend 避免拼音过程触发请求；cancel / checkBlank 处理空值与提交按钮状态。

- 源码：`app/javascripts/stimulus/form/search-input.js`
- 注册：是
- 示例页：`/ui/stimulus/form/search_input`
- Targets：input, content, submit
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect, submitTargetConnected, submit, checkBlank, enterSubmit, cancel
- 复用样式：`has-addons`, `button`, `control`, `field`, `input`
- 二开组件类：`has-addons`
- work 项目用例：`engine/rails_com/app/views/filter_form/_filter_default_search.html.erb:1`

最小用法：

```html
<div data-controller="search-input" data-search-input-url-value="/search">
  <input data-search-input-target="input" name="q">
  <button data-search-input-target="submit">搜索</button>
</div>
```

项目内真实用法：

```erb
<div data-controller="search-input" class="field has-addons mb-0">
```

> 备注：有 url value 时每次输入都会 POST；示例用结构示意避免持续请求。

> 示例页以结构示意呈现（外部运行时依赖）。

### `single-input` — 单行即时提交表单

底部单行表单：input target 连接时去掉 id、设置 enterKeyHint=done，回车或失焦且值有变化时自动提交；select target 点击即提交。

- 源码：`app/javascripts/stimulus/form/single-input.js`
- 注册：是
- 示例页：`/ui/stimulus/form/single_input`
- Targets：input, select
- Values：—
- Classes：—
- Outlets：—
- 方法：inputTargetConnected, selectTargetConnected
- 复用样式：`box`, `input`, `select`
- work 项目用例：`engine/rails_com/app/views/application/show.html.erb:2`

最小用法：

```html
<form data-controller="single-input" class="fixed-grid has-2-cols">
  <input data-single-input-target="input" name="remark">
  <select data-single-input-target="select" name="state"></select>
</form>
```

项目内真实用法：

```erb
<div id="box" data-controller="single-input" class="fixed-grid has-2-cols">
```

> 备注：connect 即绑定自动提交，需要真实接口；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `sse` — SSE 流式接收

Server-Sent Events 接收：connect 用 url value 建立 EventSource，监听 message 与 done 事件，把返回的 text 追加到 #receive_<id> 容器并滚动 #chat_box 到底部，done 时关闭连接。

- 源码：`app/javascripts/stimulus/form/sse.js`
- 注册：是
- 示例页：`/ui/stimulus/form/sse`
- Targets：—
- Values：url (String), id (String)
- Classes：—
- Outlets：—
- 方法：connect, handleMessageEvent, handleDoneEvent
- 复用样式：`box`
- work 项目用例：`engine/rails_one_ai/app/views/one_ai/admin/messages/_message_receive.html.erb:2`

最小用法：

```html
<div data-controller="sse" data-sse-id-value="42" data-sse-url-value="/messages/42/stream"></div>
<div id="chat_box"><div id="receive_42"></div></div>
```

项目内真实用法：

```erb
data-controller="sse" data-sse-id-value="<%= model.id %>" data-sse-url-value="<%= url_for(action: 'show', id: model.id) %>"
```

> 备注：需要服务端 text/event-stream 接口；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `sse-form` — SSE 流式提交

SSE 表单提交：commit() 阻止默认提交、清空表单、克隆 sse-send outlet 作为「我的消息」气泡，然后 fetch 表单 action 并按行解析 data: 增量文本追加到 #chat_box。

- 源码：`app/javascripts/stimulus/form/sse-form.js`
- 注册：是
- 示例页：`/ui/stimulus/form/sse_form`
- Targets：—
- Values：—
- Classes：—
- Outlets：sse-receive, sse-send
- 方法：connect, commit, xx
- 复用样式：`box`, `button`, `input`, `is-small`

最小用法：

```html
<form data-controller="sse-form" data-sse-form-sse-receive-outlet="#receive" data-sse-form-sse-send-outlet="#send">
  <input name="content" id="content"><button data-action="click->sse-form#commit">发送</button>
</form>
```

> 备注：依赖 sse-receive / sse-send outlet 与 #chat_box 容器，且 #content 必须存在；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `sse-receive` — SSE 接收气泡

SSE 消息气泡（接收侧）：只有 content target，作为 sse-form 的 outlet 被克隆，其它逻辑由 sse-form / sse 负责。

- 源码：`app/javascripts/stimulus/form/sse-receive.js`
- 注册：是
- 示例页：`/ui/stimulus/form/sse_receive`
- Targets：content
- Values：—
- Classes：—
- Outlets：—
- 方法：—
- 复用样式：`is-fit`, `media-content`, `box`, `media`
- 二开组件类：`is-fit`, `media-content`

最小用法：

```html
<div data-controller="sse-receive" class="media is-fit">
  <div data-sse-receive-target="content" class="media-content"></div>
</div>
```

### `sse-send` — SSE 发送气泡

SSE 消息气泡（发送侧）：只有 content target，sse-form 提交时克隆它并写入用户刚发的内容。

- 源码：`app/javascripts/stimulus/form/sse-send.js`
- 注册：是
- 示例页：`/ui/stimulus/form/sse_send`
- Targets：content
- Values：—
- Classes：—
- Outlets：—
- 方法：—
- 复用样式：`is-fit`, `media-content`, `box`, `media`
- 二开组件类：`is-fit`, `media-content`
- work 项目用例：`engine/rails_one_ai/app/views/one_ai/admin/messages/_message_send.html.erb:3`

最小用法：

```html
<div data-controller="sse-send" class="media is-fit">
  <div data-sse-send-target="content" class="media-content"></div>
</div>
```

项目内真实用法：

```erb
<div data-sse-send-target="content" class="media-content"><%= model.content %></div>
```

### `taxon` — 级联分类选择

级联分类选择：choose() 把选中的 node_id、当前元素 id 以及 params value 拼进 url，GET 一个 turbo-stream 响应并渲染；清空选项时 remove 掉所有带相同 title value 的下级 select。

- 源码：`app/javascripts/stimulus/form/taxon.js`
- 注册：是
- 示例页：`/ui/stimulus/form/taxon`
- Targets：—
- Values：url (String), title (String), params (Object)
- Classes：—
- Outlets：—
- 方法：choose, clear
- 复用样式：`select`
- work 项目用例：`engine/rails_com/app/views/com/nodes/_children_options.html.erb:2`

最小用法：

```html
<select data-controller="taxon" data-taxon-url-value="nodes/children"
          data-taxon-title-value="parent_ancestors" data-action="change->taxon#choose">
  <option value="">请选择</option><option value="1">分类一</option>
</select>
```

项目内真实用法：

```erb
data-controller="taxon" data-taxon-url-value="nodes/children" data-taxon-title-value="parent_ancestors_in..."
```

> 备注：choose 会 GET 一个 turbo-stream 片段；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `time-range` — 时间段快捷选择

时间段快捷选择：点击带 data-start-at / data-finish-at 的按钮，把两个时间写入 start / finish target，省去手动填两个 datetime-local。

- 源码：`app/javascripts/stimulus/form/time-range.js`
- 注册：是
- 示例页：`/ui/stimulus/form/time_range`
- Targets：start, finish
- Values：—
- Classes：—
- Outlets：—
- 方法：time
- 复用样式：`buttons`, `box`, `button`, `field`, `input`, `is-small`
- 二开组件类：`buttons`
- work 项目用例：`engine/rails_trade/app/views/trade/my/carts/_fetch_time.html.erb:1`

最小用法：

```html
<div data-controller="time-range">
  <button data-start-at="2026-12-02T09:00" data-finish-at="2026-12-02T18:00" data-action="click->time-range#time">今天</button>
  <input data-time-range-target="start" type="datetime-local">
  <input data-time-range-target="finish" type="datetime-local">
</div>
```

项目内真实用法：

```erb
<div data-controller="weui-dialog time-range" id="fetch_dialog_<%= model.id %>" ...>
```

### `total` — 金额合计联动

金额合计三向联动：改优惠（reduce）或利润（profit）重算总价，改总价反算优惠 / 利润；计算基于 defaultValue，避免多次改动累积误差。

- 源码：`app/javascripts/stimulus/form/total.js`
- 注册：是
- 示例页：`/ui/stimulus/form/total`
- Targets：reduce, profit, total
- Values：—
- Classes：—
- Outlets：—
- 方法：updateReduce, updateProfit, updateTotal
- 复用样式：`has-addons`, `box`, `button`, `control`, `field`, `input`
- 二开组件类：`has-addons`
- work 项目用例：`engine/rails_factory/app/views/factory/admin/productions/_new_modal_form.html.erb:1`

最小用法：

```html
<form data-controller="total">
  <input data-total-target="reduce" value="10" data-action="input->total#updateReduce">
  <input data-total-target="profit" value="5" data-action="input->total#updateProfit">
  <input data-total-target="total" value="115" data-action="input->total#updateTotal">
</form>
```

项目内真实用法：

```erb
<%= form_with ... data: { controller: 'total' } do |f| %>
```

### `typer` — 远端自动补全

远端自动补全：input target 输入时把值 POST 给 url value（turbo-stream 返回候选列表），中文输入法结束后再触发；choose() 把候选项的 data-id / data-name 写回 value / input target 并清空候选区。

- 源码：`app/javascripts/stimulus/form/typer.js`
- 注册：是
- 示例页：`/ui/stimulus/form/typer`
- Targets：input, value, content
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect, form, conForm, remoteFilter, clear, choose
- 复用样式：`is-border`, `panel-block`, `input`, `panel`
- 二开组件类：`is-border`, `panel-block`
- work 项目用例：`engine/rails_bench/app/views/bench/admin/provides/_provider_search.html.erb:6`

最小用法：

```html
<div data-controller="typer" data-typer-url-value="/users/search" class="panel">
  <input data-typer-target="input" name="q">
  <input type="hidden" data-typer-target="value" name="user_id">
  <div data-typer-target="content"></div>
</div>
```

项目内真实用法：

```erb
<div class="panel" data-controller="typer" data-typer-url-value="<%= url_for(action: 'search') %>">
```

> 备注：候选项由服务端 turbo-stream 渲染到 content target；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `typer-local` — 本地自动补全

本地自动补全：输入框聚焦时展开 container target，输入时按 data-name 前缀过滤候选、把匹配片段用 .text-warning 高亮；choose() 把 data-id / data-name 写回 value / input target 并收起列表。

- 源码：`app/javascripts/stimulus/form/typer-local.js`
- 注册：是
- 示例页：`/ui/stimulus/form/typer_local`
- Targets：input, value, content, container
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect, search, conSearch, doSearch, clear, hideContainer, choose
- 复用样式：`is-border`, `panel-block`, `input`, `panel`
- 二开组件类：`is-border`, `panel-block`

最小用法：

```html
<div data-controller="typer-local" class="panel is-border">
  <input data-typer-local-target="input">
  <input type="hidden" data-typer-local-target="value" name="id">
  <div data-typer-local-target="container">
    <a data-name="设计部" data-id="1"><span data-typer-local-target="content">设计部</span></a>
  </div>
</div>
```

> 备注：复用 .panel.is-border（bulma/components/panel_ext.scss）与 .text-warning；候选项的父节点必须带 data-name / data-id。

## Bulma 组件 bulma

Bulma 组件的开合与状态切换，复用 app/stylesheets/bulma 原生与 *_ext 样式。

### `auto-active` — 当前链接高亮

给链接做当前页高亮：连接时比较 element.pathname 与 location.pathname，相同则加 .is-active。配合 .menu .menu-item 使用，比服务端判断当前路由更省事。

- 源码：`app/javascripts/stimulus/bulma/auto-active.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/auto_active`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`menu-item`, `menu-list`, `box`, `menu`
- 二开组件类：`menu-item`, `menu-list`
- work 项目用例：`engine/rails_ui/app/views/ui/base/_nav.html.erb（本导航即使用它）`

最小用法：

```html
<a data-controller="auto-active" href="/ui/stimulus/bulma/auto_active" class="menu-item">当前页</a>
```

> 备注：只适用于带 pathname 的元素（a / area）；.menu-item.is-active 的样式来自 bulma/components/menu_ext.scss。

### `bulma-dropdown` — 下拉菜单

最薄的一层：appear() 给 .dropdown 切换 .is-active，由 data-action 触发。项目里口语说的「dropdown 组件」注册名其实是 bulma-dropdown（dropdown 只是 Bulma 的 CSS 类名）。

- 源码：`app/javascripts/stimulus/bulma/dropdown.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/bulma_dropdown`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：appear
- 复用样式：`dropdown-content`, `dropdown-menu`, `dropdown-trigger`, `button`, `dropdown`, `is-left`
- 二开组件类：`dropdown-content`, `dropdown-menu`, `dropdown-trigger`
- work 项目用例：`engine/rails_event/app/views/application/_filter_dropdown_areas.html.erb:3`

最小用法：

```html
<div data-controller="bulma-dropdown" class="dropdown">
  <div class="dropdown-trigger"><button data-action="click->bulma-dropdown#appear" class="button">菜单</button></div>
  <div class="dropdown-menu"><div class="dropdown-content"><a class="dropdown-item">选项</a></div></div>
</div>
```

项目内真实用法：

```erb
<div data-controller="bulma-dropdown" class="dropdown is-left mr-3">
  <div class="dropdown-trigger"><button data-action="bulma-dropdown#appear" class="button">
```

### `menu` — 侧边菜单选中

侧边菜单选中态：enter() 清掉所有 .menu-list 子项上的 .is-active，再给被点击的项加上。文档站左侧导航的外层就挂着 data-controller="menu"。

- 源码：`app/javascripts/stimulus/bulma/menu.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/menu`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：enter
- 复用样式：`as-side`, `is-active`, `menu-item`, `menu-list`, `box`, `menu`
- 二开组件类：`as-side`, `is-active`, `menu-item`, `menu-list`
- work 项目用例：`engine/rails_com/app/views/panel/_nav_old.html.erb:1`

最小用法：

```html
<div data-controller="menu" class="menu as-side">
  <ul class="menu-list"><li><a class="menu-item" data-action="click->menu#enter">菜单项</a></li></ul>
</div>
```

项目内真实用法：

```erb
<nav data-controller="menu" id="admin_menu" class="menu as-wrap" ...>
```

> 备注：复用 .menu.as-side / .menu-item（bulma/components/menu_ext.scss）。

### `menu-popup` — 侧栏弹出菜单

侧栏二级弹出菜单：鼠标移入 / 移出打开关闭 .is-active，并按弹出层实际高度决定向上还是向下展开；aimTargetConnected 用 ResizeObserver 把弹出层贴到父级右边缘。

- 源码：`app/javascripts/stimulus/bulma/menu-popup.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/menu_popup`
- Targets：trigger, aim
- Values：openClass (String), closeClass (String)
- Classes：—
- Outlets：—
- 方法：connect, aimTargetConnected, open, close, enter
- 复用样式：`dropdown-content`, `dropdown-menu`, `dropdown-trigger`, `menu-item`, `menu-list`, `pop-right`, `box`, `dropdown`, `menu`
- 二开组件类：`dropdown-content`, `dropdown-menu`, `dropdown-trigger`, `menu-item`, `menu-list`, `pop-right`
- work 项目用例：`engine/rails_audit/app/views/panel/_audit_nav_popup.html.erb:1`

最小用法：

```html
<div data-controller="menu-popup" class="dropdown pop-right">
  <div class="dropdown-trigger" data-menu-popup-target="trigger">一级菜单</div>
  <div class="dropdown-menu" data-menu-popup-target="aim"><div class="dropdown-content">…</div></div>
</div>
```

项目内真实用法：

```erb
<div data-controller="menu-popup" class="dropdown pop-right">
```

> 备注：.dropdown.pop-right 来自 bulma/components/dropdown_ext.scss；open() 会向上追溯三层父元素取 scrollTop，挂在 menu-list > li 下最稳妥。

### `modal` — 弹窗

弹窗生命周期：show/hide/toggle 切换 .is-active 与 html.clipped；close() 移除节点；submitClose() 先提交表单再关闭；closeCheck() 会检查表单是否被改动并弹确认框，防止误关丢失输入。

- 源码：`app/javascripts/stimulus/bulma/modal.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/modal`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：close, submitClose, hide, show, toggle, disconnect, closeCheck
- 复用样式：`is-active`, `modal-card`, `modal-card-body`, `modal-card-foot`, `modal-card-head`, `modal-card-title`, `box`, `button`, `delete`, `input`, `modal`
- 二开组件类：`is-active`, `modal-card`, `modal-card-body`, `modal-card-foot`, `modal-card-head`, `modal-card-title`
- work 项目用例：`engine/rails_com/app/views/layouts/frame/modal.html.erb:1`

最小用法：

```html
<turbo-frame id="modal" data-controller="modal" class="modal is-active">
  <div class="modal-background"></div>
  <div class="modal-card">
    <header class="modal-card-head"><p class="modal-card-title">标题</p>
      <button type="button" data-action="modal#close" class="delete"></button></header>
    <section class="modal-card-body">内容</section>
    <footer class="modal-card-foot"><button data-action="modal#hide" class="button">取消</button></footer>
  </div>
</turbo-frame>
```

项目内真实用法：

```erb
<turbo-frame id="modal" data-controller="modal" class="modal is-active">
  <button type="button" data-action="modal#close" class="delete"></button>
```

> 备注：复用 Bulma .modal / .modal-card 与二开的 .modal.as-preview（modal_ext.scss）。真实项目由 turbo-frame #modal 承载，通常初始就带 is-active。

### `navbar` — 导航栏

导航栏：scroll value 为真时随滚动在 old-class / new-class 之间切换（并同步显隐 old / new targets），toggle() 切换汉堡按钮与 menu target 的 .is-active。

- 源码：`app/javascripts/stimulus/bulma/navbar.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/navbar`
- Targets：menu, old, new
- Values：scroll (Boolean)
- Classes：old, new
- Outlets：—
- 方法：connect, scrollLook, toggle
- 复用样式：`navbar-brand`, `navbar-item`, `navbar-menu`, `navbar`
- 二开组件类：`navbar-brand`, `navbar-item`, `navbar-menu`
- work 项目用例：`engine/rails_com/app/views/admin/_nav_bar.html+pad.erb:1`

最小用法：

```html
<nav class="navbar is-light" data-controller="navbar" data-navbar-scroll-value="true"
       data-navbar-old-class="is-light" data-navbar-new-class="is-dark">
  <div class="navbar-brand"><a class="navbar-burger" data-action="click->navbar#toggle">…</a></div>
  <div class="navbar-menu" data-navbar-target="menu"><div class="navbar-start"><a class="navbar-item">首页</a></div></div>
</nav>
```

项目内真实用法：

```erb
<nav class="navbar is-sticky is-light" data-controller="navbar" data-navbar-scroll-value="true" data-navbar-new-class="is-dark" data-navbar-old-class="is-light">
```

> 备注：static classes = [old, new]，对应 data-navbar-old-class / data-navbar-new-class；.navbar.is-sticky 来自 navbar_ext.scss。

### `popup` — 浮层菜单

浮层菜单：popup target 接入时先隐藏 menu / overlay；open() 同时显示，hidden() 再次隐藏，close() 移除触发元素与 popup target。

- 源码：`app/javascripts/stimulus/bulma/popup.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/popup`
- Targets：popup, menu, overlay
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, popupTargetConnected, close, open, hidden
- 复用样式：`as-popup`, `box`, `button`, `display-none`, `is-small`
- 二开组件类：`as-popup`
- work 项目用例：`engine/rails_com/app/views/filter_form/_filter_value_dropdown.html.erb:1`

最小用法：

```html
<div data-controller="popup">
  <div data-popup-target="popup" class="as-popup">
    <div data-popup-target="menu" class="display-none">菜单</div>
  </div>
  <div data-popup-target="overlay" class="display-none" data-action="click->popup#close"></div>
  <button data-action="click->popup#open">打开</button>
</div>
```

项目内真实用法：

```erb
<div ... data-controller="popup" class="max-fullwidth size-0">
```

> 备注：.as-popup / .popup-container / .overlay 来自 bulma/helpers/popup_ext.scss。popupTargetConnected 会在 popup target 接入时访问 menu / overlay target，三者必须同时存在；close() 是一次性动作，会移除 popup target。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `skeleton` — 骨架屏结束

骨架屏收尾：appear(event) 从触发元素的父节点上移除 .is-skeleton，通常绑在图片的 load 事件上，内容加载完成后关掉占位动画。

- 源码：`app/javascripts/stimulus/bulma/skeleton.js`
- 注册：是
- 示例页：`/ui/stimulus/bulma/skeleton`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：appear
- 复用样式：`is-skeleton`, `box`, `image`
- 二开组件类：`is-skeleton`
- 未编译进 application.css：`is-skeleton`
- work 项目用例：`engine/rails_trade/app/views/trade/my/base/_privilege.html.erb:3`

最小用法：

```html
<div class="is-skeleton">
  <img data-controller="skeleton" data-action="load->skeleton#appear" src="avatar.png">
</div>
```

项目内真实用法：

```erb
<figure data-controller="skeleton" class="image is-128x128 is-skeleton mt-2">
```

> 备注：.is-skeleton 定义在 bulma/base/skeleton.scss，但该文件未被 _index.scss 转发，当前未编译进 application.css（页面会标红提示）。

## 图表组件 antv

基于 @antv/g2 的图表封装。默认不随 application.js 注册，文档站通过 head_extra_js 额外引入 antv.js。

### `antv-bar` — 柱状图

柱状图：继承 antv/base，在 Chart 上设置 type: interval 后 render()。数据可来自 data value（JSON 数组）、url value（自动请求 .json）或 options value（完整 G2 配置）。

- 源码：`app/javascripts/stimulus/antv/bar.js`
- 注册：是
- 额外入口：`antv.js`
- 示例页：`/ui/stimulus/antv/antv_bar`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- work 项目用例：`engine/rails_com/app/views/log/panel/home/index.html.erb:5`

最小用法：

```html
<div data-controller="antv-bar" style="height:260px"
       data-antv-bar-data-value='[{"title":"一月","value":120},{"title":"二月","value":210}]'></div>
```

项目内真实用法：

```erb
data-controller="antv-bar"
```

> 备注：文档站通过 ui/base/_head_extra_js 额外引入 antv.js 注册该分组；宿主应用默认不包含 antv，需要 import "rails_ui/stimulus/antv"。

### `antv-line` — 折线图

折线图：继承 antv/base，编码 x=title / y=value、平滑曲线、y 轴千分位格式化，并显示数值标签。

- 源码：`app/javascripts/stimulus/antv/line.js`
- 注册：是
- 额外入口：`antv.js`
- 示例页：`/ui/stimulus/antv/antv_line`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- work 项目用例：`engine/rails_trade/app/views/trade/items/chart.html.erb:3`

最小用法：

```html
<div data-controller="antv-line" style="height:260px" data-antv-line-url-value="/charts/month"></div>
```

项目内真实用法：

```erb
<div data-controller="antv-line" data-antv-line-url-value="<%= url_for(action: 'month') %>"></div>
```

> 备注：url value 会被自动补成 .json 后缀并交给 G2 的 fetch data；data value 适合内联小数据。

### `antv-pie` — 饼图

饼图：stackY + theta 坐标，按 category 分色、value 决定占比，外部标签显示「分类: 数值」，图例在底部居中。

- 源码：`app/javascripts/stimulus/antv/pie.js`
- 注册：是
- 额外入口：`antv.js`
- 示例页：`/ui/stimulus/antv/antv_pie`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect

最小用法：

```html
<div data-controller="antv-pie" style="height:300px"
       data-antv-pie-data-value='[{"category":"设计","value":35},{"category":"研发","value":45}]'></div>
```

### `antv-line-multi` — 多序列折线图

多序列折线图：按 symbol 分色，同时绘制 line 与 point 两种 mark，x=date / y=value。

- 源码：`app/javascripts/stimulus/antv/line-multi.js`
- 注册：是
- 额外入口：`antv.js`
- 示例页：`/ui/stimulus/antv/antv_line_multi`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect

最小用法：

```html
<div data-controller="antv-line-multi" style="height:300px"
       data-antv-line-multi-data-value='[{"date":"2026-01","value":12,"symbol":"A"}]'></div>
```

> 备注：源码使用 G2 v4 的 chart.encode() / chart.line() / chart.point() API，而项目依赖是 @antv/g2 5.x；真实渲染前需按 v5 的 chart.options() 写法改造。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `antv-line-x` — 横向条形图

横向条形图：转置坐标、隐藏坐标轴、数值格式化成 ¥ 金额并带白色标签，style / labels values 预留给调用方传 G2 配置。

- 源码：`app/javascripts/stimulus/antv/line-x.js`
- 注册：是
- 额外入口：`antv.js`
- 示例页：`/ui/stimulus/antv/antv_line_x`
- Targets：—
- Values：style (Object), labels (Object)
- Classes：—
- Outlets：—
- 方法：connect

最小用法：

```html
<div data-controller="antv-line-x" style="height:260px"
       data-antv-line-x-data-value='[{"name":"订单","value":128.5}]'></div>
```

> 备注：与 line-multi 一样使用 G2 v4 的 chart.encode() / chart.type / chart.label() API，需要先适配 @antv/g2 5.x；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

## 日历组件 calendar

FullCalendar 月视图封装。宿主应用目前没有对应的 JS 入口，需要自行 import rails_ui/stimulus/calendar。

### `calendar-month` — 全日历月视图

FullCalendar 月视图：用 dayGridPlugin 渲染 dayGridMonth，eventSources 由 url value（默认 /events）与 urls value 组成，事件上的 img 扩展属性会作为背景图。

- 源码：`app/javascripts/stimulus/calendar/month.js`
- 注册：是
- 额外入口：`宿主应用需新增 calendar.js`
- 示例页：`/ui/stimulus/calendar/calendar_month`
- Targets：—
- Values：url (String), urls (Array)
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`box`
- work 项目用例：`engine/rails_event/app/views/eventual/admin/home/index.html.erb:2`

最小用法：

```html
<div data-controller="calendar-month"
       data-calendar-month-url-value="/events/summary"
       data-calendar-month-urls-value='["/holidays"]'></div>
```

项目内真实用法：

```erb
data-controller="calendar-month" data-calendar-month-url-value="<%= url_for(controller: 'events', action: 'summary') %>"
```

> 备注：stimulus/calendar.js 只负责注册，但主项目 app/javascript 下没有 calendar.js 入口，也没有任何 layout 引入它；宿主应用需新增 import "rails_ui/stimulus/calendar" 并在页面引入。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

## Action Cable 组件 channels

Action Cable 订阅封装，随 application.js 默认注册；需要服务端频道配合。

### `log-channel` — 实时日志频道

订阅 Com::LogChannel（room=room），收到消息时往挂载元素追加一个 <p> 并滚动到底部，用于实时日志输出。

- 源码：`app/javascripts/stimulus/channels/log_channel.js`
- 注册：是
- 示例页：`/ui/stimulus/channels/log_channel`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/com/my/ssh_keys/show.html.erb:22`

最小用法：

```html
<div data-controller="log-channel" class="box" style="height:160px;overflow:auto"></div>
```

项目内真实用法：

```erb
data-controller="log-channel"
```

> 备注：频道名固定 Com::LogChannel、room=room，依赖服务端 Action Cable；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `notice-channel` — 通知频道

订阅 Notice::ReceiverChannel，收到消息时用 Turbo.renderStreamMessage 渲染 turbo-stream，并给 #notice_show 加 .color-danger 提示有新通知。

- 源码：`app/javascripts/stimulus/channels/notice_channel.js`
- 注册：是
- 示例页：`/ui/stimulus/channels/notice_channel`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- 复用样式：`box`, `button`, `is-small`
- work 项目用例：`engine/rails_notice/app/views/application/_notice_navbar.html.erb:2`

最小用法：

```html
<nav data-controller="notice-channel" data-turbo-frame="main">
  <a id="notice_show">通知</a>
</nav>
```

项目内真实用法：

```erb
data: { controller: 'notice-channel', turbo_frame: 'main' }
```

> 备注：需要 #notice_show 元素与服务端 Notice::ReceiverChannel；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `session-channel` — 扫码登录二维码频道

微信扫码登录：订阅 Wechat::SessionChannel（state 取自 URL 参数），收到二维码 data_url 时更新 #login_qrcode 并重置 #login_count_down 倒计时。

- 源码：`app/javascripts/stimulus/channels/session_channel.js`
- 注册：是
- 示例页：`/ui/stimulus/channels/session_channel`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, subscribe, disconnect
- 复用样式：`box`, `display-none`
- work 项目用例：`engine/rails_wechat/app/views/wechat/wechat/_login_form.html.erb:6`

最小用法：

```html
<%= image_tag svg_data_url('placeholder.svg'), data: { controller: 'session-channel' }, id: 'login_qrcode' %>
```

项目内真实用法：

```erb
<%= image_tag svg_data_url('placeholder.svg'), data: { controller: 'session-channel' }, id: 'login_qrcode' %>
```

> 备注：依赖 URL 的 state 参数、count-down controller 与服务端 Wechat::SessionChannel；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `session-init-channel` — 扫码登录初始化频道

扫码登录初始化：用 url value（跨域 AUTH_HOST）或默认 consumer 建立连接，订阅 Wechat::SessionInitChannel 并带上 URL 里的 state。

- 源码：`app/javascripts/stimulus/channels/session_init_channel.js`
- 注册：是
- 示例页：`/ui/stimulus/channels/session_init_channel`
- Targets：—
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect, subscribe, disconnect
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_com/app/views/application/_login_navbar.html.erb:5`

最小用法：

```html
<a data-controller="session-init-channel" data-session-init-channel-url-value="wss://auth.example.com/cable"
     data-turbo-frame="main">扫码登录</a>
```

项目内真实用法：

```erb
controller: 'session-init-channel', **{ session_init_channel_url_value: ENV['AUTH_HOST'] }.compact
```

> 备注：url value 用于连接另一台认证服务器的 Action Cable；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `session-login-channel` — 扫码登录完成频道

扫码登录完成：订阅 Wechat::SessionLoginChannel，收到含 url 的消息后 Turbo.visit 跳转到登录后的页面（默认 /）。

- 源码：`app/javascripts/stimulus/channels/session_login_channel.js`
- 注册：是
- 示例页：`/ui/stimulus/channels/session_login_channel`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, subscribe, disconnect
- work 项目用例：`engine/rails_wechat/app/views/wechat/wechat/_login_form.html.erb:4`

最小用法：

```html
<img data-controller="session-login-channel" id="login_qrcode" src="qrcode.png">
```

项目内真实用法：

```erb
data: { controller: 'session-login-channel' }, id: 'login_qrcode'
```

> 备注：与 session-channel 用在同一个二维码元素上，收到消息即跳转；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `done` — 任务完成频道

后台任务完成通知：订阅 Datum::DoneChannel，收到消息时把 data 交给 Turbo.renderStreamMessage，常用于刷新进度条或任务列表。

- 源码：`app/javascripts/stimulus/channels/done_channel.js`
- 注册：是
- 示例页：`/ui/stimulus/channels/done`
- Targets：—
- Values：content (String)
- Classes：—
- Outlets：—
- 方法：connect, disconnect
- work 项目用例：`engine/rails_data/app/views/datum/panel/table_lists/_run/_process.html.erb:1`

最小用法：

```html
<progress data-controller="done" max="100" class="progress is-primary">15%</progress>
```

项目内真实用法：

```erb
<progress data-controller="done" max="100" class="progress is-primary">15%</progress>
```

> 备注：注册名是 done（不是 done-channel）；示例用结构示意避免建立无用长连接。

> 示例页以结构示意呈现（外部运行时依赖）。

## Turbo 组件 turbo

Turbo Frame 辅助组件，随 application.js 默认注册。

### `frame-append` — Frame 资源追加到 head

把子元素在 load 事件后追加到 document.head：用于 turbo-frame 里返回的 <script>/<link> 等资源节点，让它们在 Turbo 渲染后真正进入 head。

- 源码：`app/javascripts/stimulus/turbo/frame-append.js`
- 注册：是
- 示例页：`/ui/stimulus/turbo/frame_append`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/layouts/frame/panel.html.erb:2`

最小用法：

```html
<div data-controller="frame-append">
  <script src="/extra.js"></script>
</div>
```

项目内真实用法：

```erb
<div data-controller="frame-append">
```

> 备注：load 事件后会把子节点移动到 head，示例用结构示意避免移动文档节点。

> 示例页以结构示意呈现（外部运行时依赖）。

### `frame-update` — Frame 更新占位

空的占位 controller：源码只有 class 定义，供 turbo-stream 响应里挂 data-controller 做节点标记 / 后续扩展，当前没有任何行为。

- 源码：`app/javascripts/stimulus/turbo/frame-update.js`
- 注册：是
- 示例页：`/ui/stimulus/turbo/frame_update`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：—
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/layouts/frame/panel.html.erb:11`

最小用法：

```html
<div data-controller="frame-update"></div>
```

项目内真实用法：

```erb
<div data-controller="frame-update">
```

## 微信组件 wx

微信 JSSDK / 小程序封装，宿主应用需引入 wechat.js / wx.js，且只在微信环境内可用。

### `mini-program` — 小程序跳转

微信小程序跳转：继承 ProgramController，getUrl() 把 data value 拼成查询串；connect 在小程序环境且 direct value 时直接跳转，link() 判断环境后调用 navTo()，支持 reLaunch（launch value）与隐藏 / 显示 show、hidden targets。

- 源码：`app/javascripts/stimulus/wx/mini-program.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/mini_program`
- Targets：show, hidden
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, link, navTo
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_auth/app/views/auth/board/home/_index_item.html.erb:3`

最小用法：

```html
<a data-controller="mini-program" data-mini-program-url-value="/pages/detail/index"
       data-mini-program-data-value='{"id":12}' data-mini-program-hide-value="true"
       data-action="click->mini-program#link">在小程序中打开</a>
```

项目内真实用法：

```erb
data-controller="mini-program"
```

> 备注：只在微信 / 小程序 WebView 内生效，依赖 window.wx 与 __wxjs_environment；宿主需引入 wechat.js。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `mp-message` — 小程序消息回传

小程序消息回传：连接时若处于小程序环境，用 wx.miniProgram.postMessage 把 data value 传回小程序（例如分享参数、下单结果）。

- 源码：`app/javascripts/stimulus/wx/mp-message.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/mp_message`
- Targets：—
- Values：data (Object)
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/application/_mini_program_message.html.erb:3`

最小用法：

```html
<div data-controller="mp-message" data-mp-message-data-value='{"type":"share","id":1}'></div>
```

项目内真实用法：

```erb
data-controller="mp-message"
```

> 备注：非小程序环境 connect 直接跳过；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `scan` — 微信扫一扫

微信扫一扫：input() 扫码后把结果（可按 regex value 提取）写进 input target；report()/form() 把扫码结果与 params / 表单数据 POST 到 data-report-url；invoke() 仅调用扫码并可按 debug value 弹出结果。

- 源码：`app/javascripts/stimulus/wx/scan.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/scan`
- Targets：input
- Values：debug (Boolean), params (Object), form (String), regex (String)
- Classes：—
- Outlets：—
- 方法：connect, input, report, form, invoke
- 复用样式：`box`, `button`, `input`, `is-small`
- work 项目用例：`engine/rails_factory/app/views/factory/me/production_items/_qrcode/_buttons.html.erb:1`

最小用法：

```html
<div data-controller="scan" data-scan-debug-value="false">
  <input data-scan-target="input" name="code">
  <button data-action="click->scan#input">扫码</button>
</div>
```

项目内真实用法：

```erb
<div data-controller="scan" data-scan-debug-value="false">
```

> 备注：connect 会把挂载元素 enabled（this.element.disabled = false）；依赖微信 JSSDK。示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `wechat` — 微信 JSSDK 动作集

微信 JSSDK 常用动作集合：connect 拉取 /wechat/js 配置；close() 关闭窗口或跳回小程序；openAddress() 收货地址；programAddress() / location() 地图；chooseImage() 选图上传并把 serverId 写进 media target 后提交表单。

- 源码：`app/javascripts/stimulus/wx/wechat.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/wechat`
- Targets：preview, media
- Values：address (String), url (String)
- Classes：—
- Outlets：—
- 方法：connect, close, openAddress, programAddress, location, chooseImage
- 复用样式：`buttons`, `box`, `button`, `is-small`
- 二开组件类：`buttons`
- work 项目用例：`engine/rails_ship/app/views/ship/my/drivers/_uploader.html.erb:6`

最小用法：

```html
<div data-controller="wechat" class="weui-uploader__input-box">
  <img data-wechat-target="preview">
  <input data-wechat-target="media" type="hidden" name="media_id">
  <button data-action="click->wechat#chooseImage">选择图片</button>
</div>
```

项目内真实用法：

```erb
<div data-controller="wechat" class="weui-uploader__input-box">
```

> 备注：connect 即调用全局 weixin_fetch("/wechat/js")，非微信页面会报错；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `wx-menu` — 微信菜单控制

微信右上角菜单控制：connect 时按 list value 隐藏指定菜单项（默认隐藏邮件与原文链接），另有 hiddenAll / showMenu / showAll 可显式调用。

- 源码：`app/javascripts/stimulus/wx/wx-menu.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/wx_menu`
- Targets：—
- Values：list (Array)
- Classes：—
- Outlets：—
- 方法：connect, hiddenMenu, hiddenAll, showMenu, showAll
- 复用样式：`box`
- work 项目用例：`engine/rails_com/app/views/application/_wx_share.html+wechat.erb:2`

最小用法：

```html
<div data-controller="wx-share wx-menu"
       data-wx-menu-list-value='["menuItem:share:email","menuItem:share:qq"]'></div>
```

项目内真实用法：

```erb
data-controller="wx-share wx-menu"
```

> 备注：connect 直接调用 wx.hideMenuItems，需要 wx.config 已完成；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `wx-share` — 微信分享信息

分享信息设置：connect 时用 title / desc / link / image / content values 分别调用 updateTimelineShareData 与 updateAppMessageShareData；content value 可单独覆盖朋友圈标题。

- 源码：`app/javascripts/stimulus/wx/wx-share.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/wx_share`
- Targets：—
- Values：title (String), desc (String), link (String), content (String), image (String)
- Classes：—
- Outlets：—
- 方法：connect, updateTimeline, updateShare
- 复用样式：`box`
- work 项目用例：`engine/rails_bench/app/views/bench/facilitates/_show/_wx_share.html.erb:3`

最小用法：

```html
<div data-controller="wx-share" data-wx-share-title-value="rails_ui 组件文档"
       data-wx-share-desc-value="Stimulus 组件示例" data-wx-share-link-value="https://example.com/ui"
       data-wx-share-image-value="https://example.com/icon.png"></div>
```

项目内真实用法：

```erb
data-controller="wx-share"
```

> 备注：connect 即调用 wx.updateTimelineShareData，必须在 wx.ready 之后；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `wxpay` — 微信支付

微信支付：connect 用 options value（appid / timestamp / noncestr / signature）执行 wx.config，auto value 为真时等待 WeixinJSBridgeReady 并调用 getBrandWCPayRequest 拉起支付。

- 源码：`app/javascripts/stimulus/wx/wxpay.js`
- 注册：是
- 额外入口：`wechat.js / wx.js`
- 示例页：`/ui/stimulus/wx/wxpay`
- Targets：load
- Values：options (Object), params (Object), debug (Boolean), auto (Boolean)
- Classes：—
- Outlets：—
- 方法：connect, onBridgeReady
- 复用样式：`box`
- work 项目用例：`engine/rails_trade/app/views/trade/my/payments/wxpay.html.erb:3`

最小用法：

```html
<div data-controller="wxpay" data-wxpay-options-value='{"appid":"...","timestamp":"..."}'
       data-wxpay-params-value='{"package":"prepay_id=..."}' data-wxpay-auto-value="true"></div>
```

项目内真实用法：

```erb
data-controller="wxpay"
```

> 备注：支付页使用 wxpay.css（只含 .number_keyboard）；示例用结构示意，切勿在文档站真实拉起支付。

> 示例页以结构示意呈现（外部运行时依赖）。

## 企业微信组件 qy

企业微信 JSSDK 封装，宿主应用需引入 qy.js，且只在企业微信环境内可用。

### `open-data` — 企业微信通讯录展示

企业微信通讯录展示：在 WWOpenData 可用时，给每个 tag target 追加 <ww-open-data> 标签（沿用其 type / openid 属性），并监听 update / error 事件；仅当 location.href 等于 url value 时立即渲染。

- 源码：`app/javascripts/stimulus/qy/open-data.js`
- 注册：是
- 额外入口：`qy.js`
- 示例页：`/ui/stimulus/qy/open_data`
- Targets：tag
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect, xx, disconnect, getUpdate, getError
- 复用样式：`box`
- work 项目用例：`engine/rails_factory/app/views/factory/our/productions/_members/_index_list.html+phone.erb:4`

最小用法：

```html
<div data-controller="open-data" data-open-data-url-value="/qy/members">
  <span data-open-data-target="tag" type="userName" openid="zhangsan"></span>
</div>
```

项目内真实用法：

```erb
<div data-controller="open-data" data-open-data-url-value="<%= session[:enter_url] %>" ...>
```

> 备注：依赖 window.WWOpenData（企业微信 JS SDK）；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

### `share-moment` — 企业微信朋友圈分享

分享到企业微信客户朋友圈：shareImage() 把 text value 与 images value（图片 URL 数组）组装成 attachments 调用 wx.invoke("shareToExternalMoments")。

- 源码：`app/javascripts/stimulus/qy/share-moment.js`
- 注册：是
- 额外入口：`qy.js`
- 示例页：`/ui/stimulus/qy/share_moment`
- Targets：—
- Values：text (String), images (Array)
- Classes：—
- Outlets：—
- 方法：shareImage
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_crm/app/views/crm/me/sources/_about_item.html.erb:13`

最小用法：

```html
<button data-controller="share-moment" data-share-moment-text-value="活动说明"
          data-share-moment-images-value='["https://example.com/a.png"]'
          data-action="click->share-moment#shareImage">分享到朋友圈</button>
```

项目内真实用法：

```erb
data-controller="share-moment"
```

> 备注：源码 shareImage() 读取了 this.debugValue，但类里没有声明 debug value；如需 debug 弹窗要补上 static values。

> 示例页以结构示意呈现（外部运行时依赖）。

## 抖音小程序组件 douyin

抖音小程序封装，宿主应用需引入 douyin.js。

### `douyin-program` — 抖音小程序跳转

抖音小程序跳转：继承 ProgramController，direct value 时 connect 直接 navTo()，noticeUrl() 用 tt.miniProgram.postMessage 回传 url；跳转成功后切换 show / hidden target。

- 源码：`app/javascripts/stimulus/douyin/douyin-program.js`
- 注册：是
- 额外入口：`douyin.js`
- 示例页：`/ui/stimulus/douyin/douyin_program`
- Targets：show, hidden
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, noticeUrl, navTo
- 复用样式：`button`, `is-small`
- work 项目用例：`engine/rails_wechat/app/views/application/require_program_login.html+douyin.erb:2`

最小用法：

```html
<a data-controller="douyin-program" data-douyin-program-url-value="/pages/detail/index"
       data-douyin-program-data-value='{"id":9}' data-action="click->douyin-program#navTo">打开抖音小程序</a>
```

项目内真实用法：

```erb
data-controller="douyin-program"
```

> 备注：依赖 window.tt（抖音小程序 JSSDK）与 douyin.js 入口；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。

## 未注册组件 extra

源码存在于 stimulus 目录，但没有在分组注册文件里注册；文档保留说明，示例需要先注册才能生效。

### `appear` — 离开页面埋点（未注册）

与 appear-hidden 相同的实现：页面切到后台时向 url value POST 一次。文件存在于 com 目录，但 com.js 没有注册它（注册的是 appear-hidden / appear-visible），因此写 data-controller="appear" 不会生效。

- 源码：`app/javascripts/stimulus/com/appear.js`
- 注册：否（分组注册文件中未出现）
- 示例页：`/ui/stimulus/com/appear`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect
- 复用样式：`box`

最小用法：

```html
<div data-controller="appear" data-appear-url-value="/stats/leave"></div>
```

> 备注：源码 com/appear.js 与 com/appear-hidden.js 内容完全一致；属于历史遗留文件。

> 示例页以结构示意呈现（外部运行时依赖）。

### `marp` — Marp 幻灯片（未注册）

Marp 幻灯片播放器：从 url value 拉取 JSON（css / html / 备注），注入样式并把 slides 逐页渲染到 container target，支持 prev / next / 左右方向键与 highlight.js 代码高亮。

- 源码：`app/javascripts/stimulus/com/marp.js`
- 注册：否（分组注册文件中未出现）
- 示例页：`/ui/stimulus/com/marp`
- Targets：container
- Values：url (String)
- Classes：—
- Outlets：—
- 方法：connect, link, prev, next, keyboard, highlight, installCss
- 复用样式：`box`
- work 项目用例：`engine/rails_markdown/app/views/markdown/posts/ppt.html.erb:1`

最小用法：

```html
<div data-controller="marp" data-marp-url-value="/slides/demo.json"
       data-marp-target="container" data-action="keydown@document->marp#keyboard"></div>
```

项目内真实用法：

```erb
<div data-controller="marp" data-marp-url-value="..." data-action="keydown@document->marp#keyboard" class="wrapper">
```

> 备注：rails_ui 的 com.js 未注册 marp；主项目 app/javascript/stimulus/index.js 从 rails_design_engine_ui 另行注册了同名 controller，且该入口不在 esbuild 的 app/javascript/*.* 打包列表里。

> 示例页以结构示意呈现（外部运行时依赖）。

### `signature` — 手写签名（未注册）

手写签名（canvas）：意图是在 canvas 上按下/移动/抬起绘制笔迹，clear() 铺白底。但当前源码有缺陷：down/move/up 调用了未定义的全局 draw()，且引用了不存在的 this.canvas，同时 form.js 没有注册它。

- 源码：`app/javascripts/stimulus/form/signature.js`
- 注册：否（分组注册文件中未出现）
- 示例页：`/ui/stimulus/form/signature`
- Targets：—
- Values：—
- Classes：—
- Outlets：—
- 方法：connect, clear, draw, down, move, up
- 复用样式：`box`, `button`, `is-small`

最小用法：

```html
<canvas data-controller="signature" width="300" height="120"
          data-action="mousedown->signature#down mousemove->signature#move mouseup->signature#up"></canvas>
```

> 备注：使用前需修正源码（draw → this.draw、this.canvas → this.element）并在 form.js 里注册；示例用结构示意。

> 示例页以结构示意呈现（外部运行时依赖）。
