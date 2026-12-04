```erb
<template id="template_admin_actions">
  <form class="button_to" method="post">
    <button class="button">操作</button>
  </form>
</template>

<div id="shortcut_1">占位</div>
<div data-controller="admin-actions" data-admin-actions-data-value='{"shortcut_1":"42"}'></div>
```

依赖宿主应用提供 id 为 template_admin_actions 的 <template>，克隆出的 form.action 固定指向 /org/admin/shortcuts/:id。
