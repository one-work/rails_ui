级联分类选择：choose() 把选中的 node_id、当前元素 id 以及 params value 拼进 url，GET 一个 turbo-stream 响应并渲染；清空选项时 remove 掉所有带相同 title value 的下级 select。

```erb
<select data-controller="taxon" data-taxon-url-value="nodes/children"
          data-taxon-title-value="parent_ancestors" data-action="change->taxon#choose">
  <option value="">请选择</option><option value="1">分类一</option>
</select>
```

choose 会 GET 一个 turbo-stream 片段；示例用结构示意。
