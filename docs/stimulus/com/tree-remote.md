远端加载的树形表格：hide value 为真时 collapseDirect() 移除所有同前缀的后续行；collapse() 删除子行并清空 checkbox 里的 expand 字段，expand() 改写 data-action 交给服务端 turbo-stream 重新插入子行。

```erb
<tr data-controller="tree-remote" data-tree-remote-target="item" id="node_1">
  <td><a data-action="click->tree-remote#collapse"><svg><use href="#caret-down"></use></svg></a>节点</td>
</tr>
```

expand 只切换图标与 data-action，真正的子行由服务端 turbo-stream 返回；示例用结构示意。
