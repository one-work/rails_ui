保持最大值 / 时间顺延：update() 在输入值超过 goal target 时把 goal 同步为新值；updateTime() 按 plus value（dayjs duration 对象）给目标时间加上一段时长，且只在 goal 还是默认值时生效。

```erb
<form data-controller="equal">
  <input data-action="change->equal#update">
  <input data-equal-target="goal">
</form>
```
