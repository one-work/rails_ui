滚动到下一个兄弟元素：next() 调用 nextElementSibling.scrollIntoView()，用于分屏引导页。content value 预留给业务侧传文案。

```erb
<div data-controller="scroll-next" class="scroll-item">
  <button data-action="click->scroll-next#next">下一屏</button>
</div>
```
