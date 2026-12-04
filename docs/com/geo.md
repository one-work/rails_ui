定位：有 url value 时把经纬度 POST 给服务端；有 assign value 时直接把经纬度写进 #latitude / #longitude / #geo 并在元素里显示。

```erb
<div data-controller="geo" data-geo-assign-value="true" id="geo_result"></div>
```
会请求浏览器定位权限；示例页用结构示意，避免无授权弹窗。