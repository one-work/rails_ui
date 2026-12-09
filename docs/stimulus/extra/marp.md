Marp 幻灯片播放器：从 url value 拉取 JSON（css / html / 备注），注入样式并把 slides 逐页渲染到 container target，支持 prev / next / 左右方向键与 highlight.js 代码高亮。

```erb
<div data-controller="marp" data-marp-url-value="/slides/demo.json"
       data-marp-target="container" data-action="keydown@document->marp#keyboard"></div>
```

rails_ui 的 com.js 未注册 marp；主项目 app/javascript/stimulus/index.js 从 rails_design_engine_ui 另行注册了同名 controller，且该入口不在 esbuild 的 app/javascript/*.* 打包列表里。
