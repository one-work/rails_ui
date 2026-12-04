横向轮播：继承 TouchController，支持触摸滑动 / 拖拽翻页，delay value > 0 时自动循环播放，dot target 同步指示点。复用 .slide / .slide-dot / .slide-next 样式。

```erb
<div data-controller="slide" data-slide-play-value="true" data-slide-circle-value="true" class="slide">
  <div class="slide-container" data-slide-target="container">
    <figure data-index="0" class="image is-active" data-action="touchmove->slide#move:passive touchend->slide#end:passive"><img src="a.jpg"></figure>
    <figure data-index="1" data-action="touchmove->slide#move:passive touchend->slide#end:passive"><img src="b.jpg"></figure>
  </div>
  <div class="slide-dot" data-slide-target="dot"><span class="icon"></span><span class="icon"></span></div>
</div>
```

需要 container target；delay value 大于 0 才自动轮播。.slide 样式来自 bulma/expand/slide.scss。
