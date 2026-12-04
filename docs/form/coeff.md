单价 × 数量 = 总价三向联动：改单价或数量重算总价，改总价反算单价。三个输入框分别用 single / quantity / total target 标记。

```erb
<div data-controller="coeff">
  <input data-coeff-target="quantity" value="2" data-action="input->coeff#updateQuantity">
  <input data-coeff-target="single" value="12.5" data-action="input->coeff#updateSingle">
  <input data-coeff-target="total" data-action="input->coeff#updateTotal">
</div>
```
