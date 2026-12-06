本地自动补全：输入框聚焦时展开 container target，输入时按 data-name 前缀过滤候选、把匹配片段用 .text-warning 高亮；choose() 把 data-id / data-name 写回 value / input target 并收起列表。

复用 .panel.is-border（bulma/components/panel_ext.scss）与 .text-warning；候选项的父节点必须带 data-name / data-id。
