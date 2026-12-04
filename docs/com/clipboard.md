一键复制：copy() 把 source target 的文本写入剪贴板，并让 toast target 播放淡入淡出动画；copyInput / copyInner 是两种变体。

```erb
<div data-controller="clipboard" class="clipboard">
  <span data-clipboard-target="source" class="truncate">要复制的文本</span>
  <button data-action="click->clipboard#copy" class="copy button">复制</button>
  <span data-clipboard-target="toast" class="display-none">已复制</span>
</div>
```

navigator.clipboard 只在安全上下文（HTTPS / localhost）可用；
