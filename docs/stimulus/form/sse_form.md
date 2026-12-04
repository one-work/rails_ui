SSE 表单提交：commit() 阻止默认提交、清空表单、克隆 sse-send outlet 作为「我的消息」气泡，然后 fetch 表单 action 并按行解析 data: 增量文本追加到 #chat_box。

```erb
<form data-controller="sse-form" data-sse-form-sse-receive-outlet="#receive" data-sse-form-sse-send-outlet="#send">
  <input name="content" id="content"><button data-action="click->sse-form#commit">发送</button>
</form>
```

依赖 sse-receive / sse-send outlet 与 #chat_box 容器，且 #content 必须存在；示例用结构示意。
