分享信息设置：connect 时用 title / desc / link / image / content values 分别调用 updateTimelineShareData 与 updateAppMessageShareData；content value 可单独覆盖朋友圈标题。

```erb
<div data-controller="wx-share" data-wx-share-title-value="rails_ui 组件文档"
       data-wx-share-desc-value="Stimulus 组件示例" data-wx-share-link-value="https://example.com/ui"
       data-wx-share-image-value="https://example.com/icon.png"></div>
```

connect 即调用 wx.updateTimelineShareData，必须在 wx.ready 之后；示例用结构示意。
