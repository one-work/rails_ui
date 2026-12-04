时间本地化：把 <time> 的文本或 data-value 里的 ISO 时间，按浏览器时区格式化（默认 YYYY-MM-DD HH:mm，data-format="human" 为带秒格式）；传 locale value 时改用 Intl.DateTimeFormat 预设。处理后移除自身 controller 防止重复格式化。

```erb
<time data-controller="time">2026-12-02T15:04:05+08:00</time>
<time data-controller="time" data-format="human" data-value="2026-12-02T15:04:05+08:00"></time>
```

项目内使用频率最高（全库 500+ 处）；依赖 dayjs，预设表在 com/time.js 内。
