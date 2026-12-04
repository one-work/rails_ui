多序列折线图：按 symbol 分色，同时绘制 line 与 point 两种 mark，x=date / y=value。

```erb
<div data-controller="antv-line-multi" style="height:300px"
       data-antv-line-multi-data-value='[{"date":"2026-01","value":12,"symbol":"A"}]'></div>
```

源码使用 G2 v4 的 chart.encode() / chart.line() / chart.point() API，而项目依赖是 @antv/g2 5.x；真实渲染前需按 v5 的 chart.options() 写法改造。示例用结构示意。
