微信扫一扫：input() 扫码后把结果（可按 regex value 提取）写进 input target；report()/form() 把扫码结果与 params / 表单数据 POST 到 data-report-url；invoke() 仅调用扫码并可按 debug value 弹出结果。

```erb
<div data-controller="scan" data-scan-debug-value="false">
  <input data-scan-target="input" name="code">
  <button data-action="click->scan#input">扫码</button>
</div>
```

connect 会把挂载元素 enabled（this.element.disabled = false）；依赖微信 JSSDK。示例用结构示意。
