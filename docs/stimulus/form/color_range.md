主题色拾取器：三个 range（hue / saturation / lightness）联动，动态给饱和度、亮度滑块写渐变背景，并把 --admin-menu / --admin-menu-darker 两个 CSS 变量写到 id value 指定的元素上。

```erb
<div data-controller="color-range" data-color-range-id-value="admin_menu" class="color-input">
  <input type="range" data-color-range-target="hue" data-action="input->color-range#hue">
  <input type="range" data-color-range-target="saturation" data-action="input->color-range#saturation">
  <input type="range" data-color-range-target="lightness" data-action="input->color-range#lightness">
</div>
```

复用 .color-input（bulma/expand/color-input.scss）。项目内的 partial 外层还挂了未注册的 text-range，文档站这里把 controller 直接挂在滑块容器上。
