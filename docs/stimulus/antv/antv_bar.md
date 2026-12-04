柱状图：继承 antv/base，在 Chart 上设置 type: interval 后 render()。数据可来自 data value（JSON 数组）、url value（自动请求 .json）或 options value（完整 G2 配置）。

```erb
<div
  data-controller="antv-bar"
  style="height:260px"
  data-antv-bar-data-value='[{"title":"一月","value":120},{"title":"二月","value":210}]'
></div>
```

文档站通过 ui/base/_head_extra_js 额外引入 antv.js 注册该分组；宿主应用默认不包含 antv，需要 import "rails_ui/stimulus/antv"。
