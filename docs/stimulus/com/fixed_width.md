把元素当前的实际宽度固化成内联 px 宽度，防止后续内容变化导致布局抖动（例如异步加载的按钮组）。

```erb
<div data-controller="fixed-width" class="box">内容</div>
```
