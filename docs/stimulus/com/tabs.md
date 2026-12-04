底部 TabBar 的点击反馈：给每个子项绑定 click，把 svg use 换成 rotate-right 图标并加 .animate-clockwise 旋转，配合 .tabs.as-bottom 使用。

```erb
<div data-controller="tabs" class="tabs as-bottom">
  <a class="is-active"><svg class="icon"><use href="#home"></use></svg><span>首页</span></a>
</div>
```

子项里必须有 <svg><use href="#..."></use></svg>，点击才会生效；.tabs.as-bottom 来自 bulma/components/tabs_ext.scss。
