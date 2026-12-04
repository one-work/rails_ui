ActiveStorage 直传图片：upload() 逐个文件做本地预览并创建 DirectUploadController 直传，previewUrl() 克隆 preview target 生成缩略图，hiddenIcon() 隐藏上传图标，removePreview() 移除预览并恢复 file input。

```erb
<div data-controller="picture" class="picture">
  <div class="file"><input type="file" data-action="change->picture#upload"></div>
  <div data-picture-target="preview" class="picture-preview display-none"><img></div>
  <button data-picture-target="upload" class="file-cta">上传</button>
  <input data-picture-target="icon" class="invisible">
</div>
```

复用 .picture / .picture-preview（bulma/expand/picture.scss）与 Bulma .file.is-boxed；upload 需要 ActiveStorage 直传接口与表单里的 commit 按钮，示例用结构示意。
