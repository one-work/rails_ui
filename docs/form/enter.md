启用 / 禁用：open() 把挂载元素内所有 input 解禁，close() 全部禁用。常与 field（嵌套表单行）组合，做「编辑这一行」的开关。

```erb
<div data-controller="enter">
  <input disabled>
  <button data-action="click->enter#open">编辑</button>
  <button data-action="click->enter#close">锁定</button>
</div>
```
