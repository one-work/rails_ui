微信右上角菜单控制：connect 时按 list value 隐藏指定菜单项（默认隐藏邮件与原文链接），另有 hiddenAll / showMenu / showAll 可显式调用。

```erb
<div data-controller="wx-share wx-menu"
       data-wx-menu-list-value='["menuItem:share:email","menuItem:share:qq"]'></div>
```

connect 直接调用 wx.hideMenuItems，需要 wx.config 已完成；示例用结构示意。
