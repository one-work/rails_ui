折线图：继承 antv/base，编码 x=title / y=value、平滑曲线、y 轴千分位格式化，并显示数值标签。

```erb
<div data-controller="antv-line" data-antv-line-url-value="/charts/month"></div>
<div data-controller="antv-line" data-antv-line-data-value="<%= @data.to_json %>"></div>
```

url value 会被自动补成 .json 后缀并交给 G2 的 fetch data；data value 适合内联小数据。
