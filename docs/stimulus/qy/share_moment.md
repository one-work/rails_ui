分享到企业微信客户朋友圈：shareImage() 把 text value 与 images value（图片 URL 数组）组装成 attachments 调用 wx.invoke("shareToExternalMoments")。

```erb
<button data-controller="share-moment" data-share-moment-text-value="活动说明"
          data-share-moment-images-value='["https://example.com/a.png"]'
          data-action="click->share-moment#shareImage">分享到朋友圈</button>
```

源码 shareImage() 读取了 this.debugValue，但类里没有声明 debug value；如需 debug 弹窗要补上 static values。
