关系图连线：点击容器时对内部所有 [data-id] 元素，计算它与目标元素的中点距离和角度，在 body 上生成 .draw-line 线段。

```erb
<div data-controller="draw-line" data-action="click->draw-line#link">
  <div data-id="source">…</div>
</div>
```
