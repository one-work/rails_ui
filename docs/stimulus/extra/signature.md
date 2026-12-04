手写签名（canvas）：意图是在 canvas 上按下/移动/抬起绘制笔迹，clear() 铺白底。但当前源码有缺陷：down/move/up 调用了未定义的全局 draw()，且引用了不存在的 this.canvas，同时 form.js 没有注册它。

```erb
<canvas data-controller="signature" width="300" height="120"
          data-action="mousedown->signature#down mousemove->signature#move mouseup->signature#up"></canvas>
```

使用前需修正源码（draw → this.draw、this.canvas → this.element）并在 form.js 里注册；示例用结构示意。
