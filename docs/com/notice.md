自动消失的通知：connect 把 duration value 写成 animationDuration，并让 progress target 从 100 递减到 0；close() 直接移除元素。

```erb
<div
  data-controller="notice"
  data-notice-duration-value="5"
  class="notification has-animate-auto-fade"
>
  <button class="delete" data-action="notice#close"></button>
  <progress data-notice-target="progress" class="progress is-small" value="100" max="100"></progress>
  消息内容
</div>
```

        淡出动画来自 .has-animate-auto-fade（bulma/animation/fade.scss）。
