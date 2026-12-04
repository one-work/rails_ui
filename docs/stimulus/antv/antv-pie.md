饼图：stackY + theta 坐标，按 category 分色、value 决定占比，外部标签显示「分类: 数值」，图例在底部居中。

```erb
<div data-controller="antv-pie" style="height:300px"
       data-antv-pie-data-value='[{"category":"设计","value":35},{"category":"研发","value":45}]'></div>
```
