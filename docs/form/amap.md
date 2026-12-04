高德地图选点：connect 时设置安全密钥并用 AMapLoader 加载 2.0 SDK，初始化地图、AutoComplete、PlaceSearch、Geocoder，选点后把 POINT(lng lat) 写进 input target、把逆地理编码结果写进 address targets。

```erb
<div data-controller="amap" data-amap-key-value="KEY" data-amap-code-value="SECURITY_CODE">
  <div data-amap-target="container" style="height:320px"></div>
  <input data-amap-target="input" name="geo">
  <input data-amap-target="address" name="address">
  <input id="tipinput" placeholder="搜索地点">
</div>
```

宿主页面需先引入 https://webapi.amap.com/loader.js（见 org/panel/organs/_head_extra_js），并提供 key / code；示例用结构示意。
