多选标签：点击候选项克隆隐藏 input 与 tag，选中项从候选列表隐藏；点 tag 可还原。依赖 Choices.js 的样式约定，但组件本身只用原生 DOM。

```erb
<div data-controller="choice" class="choices">
  <input type="hidden" name="tag_ids[]" data-choice-target="template">
  <span data-choice-target="tag" class="tag display-none"><span></span></span>
  <div data-choice-target="list" class="dropdown-menu display-none">
    <a data-id="1" data-title="设计" data-action="click->choice#select">设计</a>
  </div>
  <div data-choice-target="overlay" data-action="click->choice#close" class="display-none"></div>
  <button data-action="click->choice#toggle">选择</button>
</div>
```
  
template target 必须是 hidden input（select 里会 cloned.value = ...），tag target 的第一个子元素用来写标题。restore() 里的选择器写成 [data-id="..." 缺少右方括号，点击删除会抛错，因此示例不放删除按钮。.choices 来自 bulma/base/choices.scss。
