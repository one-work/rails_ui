从图库选图：select() 用 data-value 生成隐藏字段插到 id value 指定元素前，移除 #modal，并调用同页 picture controller 的 previewUrl() 显示所选图片。

```erb
<a data-controller="picture-select" data-picture-select-id-value="cover_id" data-value="12"
     data-url="/covers/12.png" data-action="click->picture-select#select">选用</a>
```

select() 会查找同页的 picture controller 生成预览，需要完整的图库弹窗结构；示例用结构示意。
