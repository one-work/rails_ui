把原生 <details> 变成手风琴：展开时关闭同级的其它 details.details；若配置了 url value，展开时额外 GET 一次（懒加载内容）。

```erb
<details data-controller="details" class="details as-boxed">
  <summary>标题</summary><div>内容</div>
</details>
```
url value 来自继承的 BaseController，展开时会发 GET 并期望 turbo-stream 响应。
