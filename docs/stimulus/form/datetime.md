把 <input type="date"> 的值拆成 Rails 多参数风格的 (1i)/(2i)/(3i) 隐藏字段，便于后端用 compose_date 之类的逻辑接收。

```erb
<form data-controller="datetime">
  <input type="date" name="record(started_at)(date)" data-action="change->datetime#default">
</form>
```
