无限滚动分页：IntersectionObserver 观察 sentinel target，进入视口时把 url value 加上 page 参数（自动 +1）发起 GET，响应以 turbo-stream 追加下一页。

```erb
<div data-controller="page" data-page-url-value="/orders">
  <div data-page-target="sentinel" data-page="1" data-total="5">
    <span>加载更多</span>
  </div>
</div>
```

sentinel 进入视口即发起请求，需要后端返回 turbo-stream；示例用结构示意避免循环加载。
