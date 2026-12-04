表格行操作列：读取 data value（含 position / title / icon / href / action / method / confirm 等），用 template_tr_action / template_tr_link 两个 <template> 克隆出按钮或链接，追加成一个带 visibility-hidden 的 td。

```erb
<tr data-controller="tr-actions" data-tr-actions-data-value='[{"position":1,"title":"编辑","href":"/edit"}]'></tr>
```

connect 即依赖 #template_tr_action / #template_tr_link，缺失会报错；常与 tree / show 组合使用。示例用结构示意。
