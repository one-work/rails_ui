横向条形图：转置坐标、隐藏坐标轴、数值格式化成 ¥ 金额并带白色标签，style / labels values 预留给调用方传 G2 配置。

```erb
<div data-controller="antv-line-x" style="height:260px"
       data-antv-line-x-data-value='[{"name":"订单","value":128.5}]'></div>
```

与 line-multi 一样使用 G2 v4 的 chart.encode() / chart.type / chart.label() API，需要先适配 @antv/g2 5.x；示例用结构示意。
