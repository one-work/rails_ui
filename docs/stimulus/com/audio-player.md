基于 Web Audio API 的音频播放基类，支持 url / auto / loop / link / next：
解码远程音频后播放，播放结束可跳转或播放下一段。player 与 video 都继承它。

```erb
<div data-controller="audio-player" data-audio-player-url-value="/audio/demo.mp3">
  <button data-action="click->audio-player#play">播放</button>
</div>
```

initialize 会创建 window.audioContext；doFetch 用 fetch + decodeAudioData，音频地址需允许跨域。作为基类，通常直接使用 player / video。
