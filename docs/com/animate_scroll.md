内容超出容器时做纵向滚动跑马灯；鼠标移入暂停并保留当前位置，移出后播放一次回到顶部。速度由 speed value 控制（px/s）。

滚动距离小于 100px 时组件直接返回，不会启用动画；CSS 变量 --animate-scroll-from / --animate-duration 由 JS 写入。
