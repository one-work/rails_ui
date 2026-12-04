
多个 item 依次以 steps() 动画打字展示，停留 hold 毫秒后切换到下一条，循环播放。

```erb
<h2 data-controller="animate-typer" data-animate-typer-interval-value="300" class="typer-wrap">
  <span class="display-none" data-animate-typer-target="item">第一句</span>
  <span class="display-none" data-animate-typer-target="item">第二句</span>
</h2>
```

每个 item 初始应带 .display-none；组件通过 .has-animate-typer（bulma/animation/typer.scss）实现逐字动画。