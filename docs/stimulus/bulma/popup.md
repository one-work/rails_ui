浮层菜单：popup target 接入时先隐藏 menu / overlay；open() 同时显示，hidden() 再次隐藏，close() 移除触发元素与 popup target。

```erb
<div data-controller="popup">
  <div data-popup-target="popup" class="as-popup">
    <div data-popup-target="menu" class="display-none">菜单</div>
  </div>
  <div data-popup-target="overlay" class="display-none" data-action="click->popup#close"></div>
  <button data-action="click->popup#open">打开</button>
</div>
```

.as-popup / .popup-container / .overlay 来自 bulma/helpers/popup_ext.scss。popupTargetConnected 会在 popup target 接入时访问 menu / overlay target，三者必须同时存在；close() 是一次性动作，会移除 popup target。示例用结构示意。
