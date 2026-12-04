把当前输入框的值同步写入 goal value 指定的元素（一般是隐藏字段），常用于把「显示用输入框」映射到「提交用字段」。

```erb
<input data-controller="assign" data-assign-goal-value="target_id" data-action="input->assign#commit">
<input type="hidden" id="target_id" name="record[value]">
```
