把事件转发给别的 controller：doClick() 调用 modal outlet 上由 click value 指定的方法，stop() 通过 id + controller value 找到任意元素上的 controller 并调用 stop()。

依赖 Stimulus outlet（data-dispatch-modal-outlet）；没有 outlet 时点击会报错，示例用结构示意。示例页路径是 /ui/stimulus/com/dispatch：action 使用 dispatch_event，避免覆盖 ActionController::Metal#dispatch(name, req, res)。
