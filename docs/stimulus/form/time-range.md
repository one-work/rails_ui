时间段快捷选择：点击带 data-start-at / data-finish-at 的按钮，把两个时间写入 start / finish target，省去手动填两个 datetime-local。

```erb
<div data-controller="time-range">
  <button data-start-at="2026-12-02T09:00" data-finish-at="2026-12-02T18:00" data-action="click->time-range#time">今天</button>
  <input data-time-range-target="start" type="datetime-local">
  <input data-time-range-target="finish" type="datetime-local">
</div>
```
