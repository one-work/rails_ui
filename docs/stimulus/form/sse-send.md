SSE 消息气泡（发送侧）：只有 content target，sse-form 提交时克隆它并写入用户刚发的内容。

```erb
<div data-controller="sse-send" class="media is-fit">
  <div data-sse-send-target="content" class="media-content"></div>
</div>
```
