微信 JSSDK 常用动作集合：connect 拉取 /wechat/js 配置；close() 关闭窗口或跳回小程序；openAddress() 收货地址；programAddress() / location() 地图；chooseImage() 选图上传并把 serverId 写进 media target 后提交表单。

```erb
<div data-controller="wechat" class="weui-uploader__input-box">
  <img data-wechat-target="preview">
  <input data-wechat-target="media" type="hidden" name="media_id">
  <button data-action="click->wechat#chooseImage">选择图片</button>
</div>
```

connect 即调用全局 weixin_fetch("/wechat/js")，非微信页面会报错；示例用结构示意。
