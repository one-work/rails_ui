SSE 消息气泡（接收侧）：只有 content target，作为 sse-form 的 outlet 被克隆，其它逻辑由 sse-form / sse 负责。

```erb
<div data-controller="sse-receive" class="media is-fit">
  <div data-sse-receive-target="content" class="media-content"></div>
</div>
```
