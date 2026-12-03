        悬停卡片：有 card target 时显示 / 隐藏它；没有时按 url value 抓取 HTML 片段插到元素前面。disconnect 会移除 card target。

```erb
<span data-controller="hover" data-action="mouseenter->hover#show mouseleave->hover#hide">
          <div data-hover-target="card" class="display-none">卡片内容</div>
        </span>
```
