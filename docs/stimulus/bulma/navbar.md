导航栏：scroll value 为真时随滚动在 old-class / new-class 之间切换（并同步显隐 old / new targets），toggle() 切换汉堡按钮与 menu target 的 .is-active。

```erb
<nav class="navbar is-light" data-controller="navbar" data-navbar-scroll-value="true"
       data-navbar-old-class="is-light" data-navbar-new-class="is-dark">
  <div class="navbar-brand"><a class="navbar-burger" data-action="click->navbar#toggle">…</a></div>
  <div class="navbar-menu" data-navbar-target="menu"><div class="navbar-start"><a class="navbar-item">首页</a></div></div>
</nav>
```

static classes = [old, new]，对应 data-navbar-old-class / data-navbar-new-class；.navbar.is-sticky 来自 navbar_ext.scss。
