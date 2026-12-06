多选标签：点击候选项克隆隐藏 input 与 tag，选中项从候选列表隐藏；点 tag 可还原。依赖 Choices.js 的样式约定，但组件本身只用原生 DOM。

template target 必须是 hidden input（select 里会 cloned.value = ...），tag target 的第一个子元素用来写标题。restore() 里的选择器写成 [data-id="..." 缺少右方括号，点击删除会抛错，因此示例不放删除按钮。.choices 来自 bulma/base/choices.scss。
