# frozen_string_literal: true

# 微信组件 wx 组件文档与示例。
# 页面数据来自 Ui::ComponentCatalog，示例视图位于 app/views/ui/wx。
module Ui
  class Stimulus::WxController < Stimulus::BaseController
    # mini-program：微信小程序跳转：继承 ProgramController，getUrl() 把 data value 拼成查询串；connect 在小程序环境且 direct value 时直接跳转，link() 判断环境后调用 navTo()，支持 reLaunch（launch value）与隐藏 / 显示 show、hidden targets
    def mini_program; end
    # mp-message：小程序消息回传：连接时若处于小程序环境，用 wx.miniProgram.postMessage 把 data value 传回小程序（例如分享参数、下单结果）
    def mp_message; end
    # scan：微信扫一扫：input() 扫码后把结果（可按 regex value 提取）写进 input target；report()/form() 把扫码结果与 params / 表单数据 POST 到 data-report-url；invoke() 仅调用扫码并可按 debug value 弹出结果
    def scan; end
    # wechat：微信 JSSDK 常用动作集合：connect 拉取 /wechat/js 配置；close() 关闭窗口或跳回小程序；openAddress() 收货地址；programAddress() / location() 地图；chooseImage() 选图上传并把 serverId 写进 media target 后提交表单
    def wechat; end
    # wx-menu：微信右上角菜单控制：connect 时按 list value 隐藏指定菜单项（默认隐藏邮件与原文链接），另有 hiddenAll / showMenu / showAll 可显式调用
    def wx_menu; end
    # wx-share：分享信息设置：connect 时用 title / desc / link / image / content values 分别调用 updateTimelineShareData 与 updateAppMessageShareData；content value 可单独覆盖朋友圈标题
    def wx_share; end
    # wxpay：微信支付：connect 用 options value（appid / timestamp / noncestr / signature）执行 wx.config，auto value 为真时等待 WeixinJSBridgeReady 并调用 getBrandWCPayRequest 拉起支付
    def wxpay; end
  end
end
