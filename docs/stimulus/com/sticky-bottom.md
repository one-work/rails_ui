吸底状态：IntersectionObserver 以父节点为 root 观察元素，当它没有完全进入视口（intersectionRatio < 1）时切上 .is-active，用于底部工具栏的吸底阴影。

```erb
<div data-controller="sticky-bottom" class="as-bottom is-sticky">底部工具栏</div>
```

复用 .is-sticky / .as-bottom / .is-active（bulma/helpers/utils_ext.scss 与 tabs_ext.scss）。
