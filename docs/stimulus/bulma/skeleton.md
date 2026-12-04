骨架屏收尾：appear(event) 从触发元素的父节点上移除 .is-skeleton，通常绑在图片的 load 事件上，内容加载完成后关掉占位动画。

```erb
<div class="is-skeleton">
  <img data-controller="skeleton" data-action="load->skeleton#appear" src="avatar.png">
</div>
```

.is-skeleton 定义在 bulma/base/skeleton.scss，但该文件未被 _index.scss 转发，当前未编译进 application.css（页面会标红提示）。
