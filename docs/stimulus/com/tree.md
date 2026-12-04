树形表格折叠：collapse / expand 按 data-depth 前缀隐藏或显示后续兄弟行，并用 SvgController.changeSvg 把箭头在 caret-right / caret-down 间切换，同时改写 data-action 实现状态翻转。

```erb
<tr data-controller="tree" data-tree-target="item" data-depth="1">
  <td><a data-action="click->tree#collapse"><svg><use href="#caret-down"></use></svg></a>父节点</td>
</tr>
<tr data-depth="1-2"><td>子节点</td></tr>
```

行必须带 data-depth 且层级以前缀表示；箭头按钮里要有 <use> 元素。示例用结构示意。
