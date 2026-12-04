复制输入框：add() 克隆 template target、清空其中的 input/textarea 并聚焦第一个；remove() 删除当前行。适合动态添加多条备注。

```erb
<div data-controller="input-clone">
  <div data-input-clone-target="template"><input name="note[]"><button data-action="click->input-clone#remove">-</button></div>
  <button data-action="click->input-clone#add">添加</button>
</div>
```
