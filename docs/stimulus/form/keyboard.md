自定义数字键盘：enter()/zeroEnter() 累加数字，dot() 加小数点，backspace() 退格；digit value 限制小数位，输入有效数字后解除 submit target 的禁用。

```erb
<div data-controller="keyboard" data-keyboard-id-value="amount" data-keyboard-dot-value="dot_flag">
  <input id="amount" readonly><span id="dot_flag" class="invisible"></span>
  <div class="number_keyboard"><div class="keyboard-button" data-action="click->keyboard#enter">1</div></div>
  <button data-keyboard-target="submit" disabled>确定</button>
</div>
```

复用 .number_keyboard 一整套类（bulma/expand/number_keyboard.scss，也是 wxpay.scss 唯一引入的文件）。
