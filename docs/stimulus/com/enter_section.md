IntersectionObserver 监测元素进入视口，给 children target 的子元素依次设置 transition-delay 并切换 has-fade-start / has-fade-end。

复用 .cards.is-3（bulma/components/card_ext.scss）与 .has-fade-* （bulma/transition/translate.scss）。