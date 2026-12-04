IntersectionObserver 监测元素进入视口，给 children target 的子元素依次设置 transition-delay 并切换 has-fade-start / has-fade-end。

```erb
<div
  data-controller="enter-section"
  data-enter-section-target="children"
  data-enter-section-threshold-value="0.15"
  class="cards is-3"
>
  <div class="card has-fade-start">…</div>
</div>
```

复用 .cards.is-3（bulma/components/card_ext.scss）与 .has-fade-* （bulma/transition/translate.scss）。