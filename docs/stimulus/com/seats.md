        选座计价：choose() 收集 form target 里所有勾选的表单控件，把其父节点的 data-seat-no 拼成字符串写进 price target。seat value 可传入座位价格表。

```erb
<form data-controller="seats" data-seats-target="form">
  <label data-seat-no="A1"><input type="checkbox" data-action="change->seats#choose">A1</label>
  <span data-seats-target="price"></span>
</form>
```
