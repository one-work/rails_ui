图片预览弹窗：点击缩略图按 data-index 找到大图，给缩略图加 hover value 指定的类，并把图片写入 preview target；next / prev 前后翻页，hide 关闭 .modal.as-preview。

```erb
<div data-controller="preview">
  <div data-preview-target="window">
    <figure data-index="0" data-action="click->preview#show"><img src="thumb.jpg"></figure>
  </div>
  <div class="modal as-preview">
    <img data-preview-target="preview" src="thumb.jpg">
    <button data-action="click->preview#hide">关闭</button>
  </div>
</div>
```

复用 .modal.as-preview / .images / .modal-prev / .modal-next（bulma/components/modal_ext.scss）。注意：show() 里的选择器写成 [data-index="..." 缺少右方括号，会抛 SyntaxError；修复为 [data-index="..."] 之后即可真正运行，因此文档站用结构示意。项目内多数页面把 controller 挂在更外层。
