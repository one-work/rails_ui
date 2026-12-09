# One Work UI

面向服务端渲染 HTML 的 CSS 与 Stimulus 组件库。CSS 基于 Bulma，并包含 One Work 扩展；交互层基于 Hotwire / Stimulus。

## 文档站

- `/ui`：文档首页与快速开始。
- `/ui/css`：按 `app/stylesheets/bulma` 源码目录分组的样式文档。
- `/ui/stimulus`：按 `app/javascripts/stimulus` 源码目录分组的交互文档。
- 详情页地址包含真实源码分组，例如 `/ui/css/elements/button`、`/ui/stimulus/com/clipboard`。

组件清单、注册状态、bundle、别名、继承、依赖和 Stimulus API 均由 `RailsUi::SourceCatalog` 从源码读取。SCSS 的类、变量、mixins、functions 和编译状态同样来自源码；编译状态从 `app/stylesheets/application.scss` 的 `@use` / `@forward` 链路计算。

示例视图只保存演示及补充说明。`docs/stimulus/<分组>/<组件>.md` 保存人工维护的用途、使用约束、后端或第三方依赖和真实用法，由详情页只读渲染；这些 Markdown 不作为组件是否存在、注册状态或 API 的依据，与源码冲突时以源码为准。中文标题位于 `config/locales/zh.controller.yml`，同样不作为组件数量或 API 的依据。

## 开发与维护

新增公开组件时，需要同时提供：

1. Stimulus 或 SCSS 源文件。
2. 实际 bundle 注册或样式转发入口。
3. 对应分组路由。
4. `app/views/ui/stimulus/<分组>` 或 `app/views/ui/css/<分组>` 下的示例视图。

分组 Controller 的 action 由源码目录生成，不再重复维护组件说明。未注册组件、内部文档控制器和基类由扫描器明确分类。

运行文档审计：

```bash
bin/rails rails_ui:audit
```

审计检查源码、Controller action、路由、示例视图、标题、`data-controller` 来源、扩展 CSS 类和模板调试注释。新源码缺少页面或路由时任务直接失败。

默认 Stimulus bundle 为 `com`、`form`、`bulma`、`channels`、`turbo`。AntV、Calendar、微信、企业微信和抖音组件需要额外 bundle。依赖外部服务或具有自动跳转等危险行为的示例只展示结构，不在文档站执行。
