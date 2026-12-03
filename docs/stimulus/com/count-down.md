连接后每秒更新 count target，归零时启用 disabled target、移除 hidden targets，并可按 reload value 重新访问页面。常用于短信验证码按钮。

```erb
<button 
  data-controller="common count-down"
  data-count-down-time-value="60"               
  data-count-down-target="count disabled"
  disabled
>获取验证码 60秒</button>
```