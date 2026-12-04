生成全屏分享遮罩：show() 往 body 追加 .weui-mask-share 元素，点一下即移除。

```erb
<button data-controller="mask" data-action="click->mask#show" class="button">显示遮罩</button>
```

.weui-mask-share 定义在 bulma_phone/expand/mask.scss，只编译进 phone.css；桌面端 application.css 下遮罩没有样式，但点击仍可移除。
