企业微信通讯录展示：在 WWOpenData 可用时，给每个 tag target 追加 <ww-open-data> 标签（沿用其 type / openid 属性），并监听 update / error 事件；仅当 location.href 等于 url value 时立即渲染。

```erb
<div data-controller="open-data" data-open-data-url-value="/qy/members">
  <span data-open-data-target="tag" type="userName" openid="zhangsan"></span>
</div>
```

依赖 window.WWOpenData（企业微信 JS SDK）；示例用结构示意。
