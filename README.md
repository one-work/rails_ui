# 内部 UI 项目

## 介绍

### 纯 CSS 库，使用 scss 开发
* 由于 js 采用 hotwired 生态，故需要一套不依赖任何 js 代码的 UI 框架，[Bulma](https://github.com/jgthms/bulma) 是纯 css UI 框架中最具影响力的开源框架，所以几乎是唯一的首选框架；
* Bulma 不仅源码简洁，更现代化，它还融合了语义 CSS 框架和 原子 CSS 框架（参见 helpers）的优点；

### js 基于 stimulus 开发
* 实现了常见 UI 框架中几乎所有常见的功能，得益于 [Stimulus](https://github.com/hotwired/stimulus)，代码量是任何其他 Javascript UI 框架代码量的五分之一或更少；

### SVG spirit
* svg 图标解决方案中性能最好的方案；

### 关于 Bulma 二次开发
* bulma 本身一直比较成熟稳定，鲜有更新，为了更适应内部开发和更加适配Rails 应用，做了如下二次开发策略；
  * 直接复制了全部 bulma 源码，且不再跟进 bulma 更新；
  * 对 scss 源码进行了语法上的精简，为了更方便阅读源码；
  * 对 css 代码逻辑进行了更适配于 rails partial 拆分的适应性开发（也就是尽量在 layout 层定义 class 的特点）

## Stimulus 组件文档站

所有 stimulus 组件都有对应的文档与示例页（共 125 个：122 个已注册组件 + 3 个未注册的历史组件）。

* 入口：`/ui`，左侧目录按 `app/javascripts/stimulus` 的分组展开；
* 文档数据：`config/ui/components.yml`（唯一数据源）。YAML 块标量里直接写原始 HTML / ERB，空字段省略；`app/controllers/ui/component_catalog.rb` 只是按文件 mtime 缓存的薄加载器，改完 yml 保存、刷新页面即可生效；
* 控制器：`app/controllers/ui/<分组>_controller.rb`，每个组件一个 action；
* 示例视图：`app/views/ui/<分组>/<action>.html.erb`，页面内含最小用法、实时示例（或结构示意）、复用的样式类、work 项目内的真实用法与备注；视图用 `<%= render layout: 'ui/base/component', locals: { component: @component } do %>` 包裹，示例 HTML 直接写在块内，由版式中的 `<%= yield %>` 注入，无需先 `capture` 成变量；
* 离线文档：`docs/STIMULUS.md`；
* 公共版式：`app/views/ui/base/_component.html.erb`、`_nav.html.erb`。

约定：

* 示例只复用 `app/stylesheets`（嵌套子模块）中的 Bulma 原生类与二开组件类，不改动样式源码；页面会列出本例用到的类，并标出尚未编译进 `application.css` 的孤儿类；
* `app/javascript/application.js` 默认只注册 com / form / bulma / channels / turbo 五组；antv 由 `app/views/ui/base/_head_extra_js.html.erb` 在图表页额外引入 `antv.js`，wx / qy / douyin / calendar 需要宿主应用自行引入对应入口；
* 依赖微信、企业微信、地图、Action Cable、SSE 等外部运行时的组件，示例用 `<template>` 展示结构，避免文档站在无依赖环境下报错；
* 注册名不是 CSS 类名（例如 `menu-popup` 对应 `.dropdown.pop-right`），示例一律写 `data-controller` 并搭配 stylesheets 的类；
* action 名不能与 ActionController 内部方法冲突，因此 `dispatch` 组件的示例路径是 `/ui/com/dispatch_event`。

维护说明：

* 改文案 / 示例片段 / 备注：直接改 `config/ui/components.yml`，保存后刷新页面生效，无需重启；
* 省略字段的默认值、HTML 转义、`prev` / `next` 导航由 `Ui::ComponentCatalog` 补齐；`action` 默认是 identifier 的连字符转下划线，`dispatch` 在 yml 里显式写了覆盖值以避开框架方法名；
* `targets` / `values` / `actions` 等 API 字段与 `css*` 标签是整理时的源码快照，改动 `app/javascripts/stimulus` 或 `app/stylesheets` 后请同步 yml；
* 新增组件：在 `app/javascripts/stimulus/<分组>.js` 注册 → 在 `config/ui/components.yml` 的对应分组加一条 → 加 controller action、路由与示例视图 → 更新 `docs/STIMULUS.md`。

