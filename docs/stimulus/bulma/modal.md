弹窗生命周期：show/hide/toggle 切换 .is-active 与 html.clipped；close() 移除节点；submitClose() 先提交表单再关闭；closeCheck() 会检查表单是否被改动并弹确认框，防止误关丢失输入。

```erb
<turbo-frame id="modal" data-controller="modal" class="modal is-active">
  <div class="modal-background"></div>
  <div class="modal-card">
    <header class="modal-card-head"><p class="modal-card-title">标题</p>
      <button type="button" data-action="modal#close" class="delete"></button></header>
    <section class="modal-card-body">内容</section>
    <footer class="modal-card-foot"><button data-action="modal#hide" class="button">取消</button></footer>
  </div>
</turbo-frame>
```

复用 Bulma .modal / .modal-card 与二开的 .modal.as-preview（modal_ext.scss）。真实项目由 turbo-frame #modal 承载，通常初始就带 is-active。
