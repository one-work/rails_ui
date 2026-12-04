        媒体播放器：继承 audio-player，connect 时同步 <audio>/<video> 时长与 progress target，toggle() 控制播放/暂停并切换封面旋转动画，cutTo() 切到 show value 指定的另一段媒体。

```erb
<figure data-controller="player" class="box">
  <audio data-player-target="media" src="/demo.mp3"></audio>
  <progress data-player-target="progress" class="progress" value="0" max="100"></progress>
  <img data-player-target="cover" class="animate-clockwise">
  <button data-action="click->player#toggle" data-player-target="hide">播放</button>
</figure>
```

需要真实媒体地址；.animate-clockwise 来自 bulma/animation/rotate.scss。示例用结构示意。
