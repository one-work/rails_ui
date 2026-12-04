视频/音频自动播放兜底：connect 时对带 autoplay 的媒体调用 play()，disconnect 时移除媒体节点释放资源；playNext() 调用继承来的 playAnd 切换到下一段。

```erb
<div data-controller="video">
  <video autoplay="autoplay" src="demo.mp4"></video>
</div>
```

浏览器自动播放策略要求 muted；disconnect 会移除 <video>/<audio>，示例用结构示意。
