时长计时：以 time value 为基准，每秒刷新 element.textContent，正计时或倒计时均可；diff value 可指定只显示某些单位（年/月/日/时/分/秒）。

```erb
<span data-controller="time-count" data-time-count-time-value="2027-01-01T00:00:00+08:00"></span>
```

依赖 dayjs + duration 插件；diff value 是 JSON 数组，属性用单引号包裹。
