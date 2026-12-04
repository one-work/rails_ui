金额合计三向联动：改优惠（reduce）或利润（profit）重算总价，改总价反算优惠 / 利润；计算基于 defaultValue，避免多次改动累积误差。

```erb
<form data-controller="total">
  <input data-total-target="reduce" value="10" data-action="input->total#updateReduce">
  <input data-total-target="profit" value="5" data-action="input->total#updateProfit">
  <input data-total-target="total" value="115" data-action="input->total#updateTotal">
</form>
```
