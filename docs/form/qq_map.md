腾讯地图选点：connect 先取浏览器定位（失败时用 geo value 或北京坐标），初始化 TMap 地图与可拖拽 marker；doSelected() 把 locationPicker 返回的经纬度 / POI 名称写进一组按 name + index 命名的隐藏字段。

```erb
<div data-controller="qq-map" data-qq-map-id-value="qq-map" data-qq-map-name-value="address" data-qq-map-key-value="KEY">
  <div data-qq-map-target="map" style="height:320px"></div>
</div>
```

宿主页面需引入腾讯地图 JS（TMap）与定位权限；示例用结构示意。
