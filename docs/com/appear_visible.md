页面从后台回到前台时，移除自身 controller 并用 Turbo.replace 重新访问当前地址，用于刷新需要实时性的数据块。

组件会 Turbo.visit(location, { action: "replace" })，需要 Turbo 环境。
