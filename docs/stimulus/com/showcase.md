商品橱窗：鼠标移入缩略图时给它加 hover value 指定的类（默认 is-border），并把 window target 中相同 data-index 的大图 z-index 提到最前。

```erb
<div data-controller="showcase">
  <div data-showcase-target="window">
    <figure data-index="0"><img src="a.jpg"></figure><figure data-index="1"><img src="b.jpg"></figure>
  </div>
  <a data-index="0" data-action="mouseover->showcase#show">图 1</a>
</div>
```

hover 默认类 .is-border 来自 bulma/helpers/border_ext.scss。与 preview 一样，show() 里的 querySelector 选择器缺少右方括号，修复为 [data-index="..."] 后才能运行，示例用结构示意。
