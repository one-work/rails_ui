Server-Sent Events 接收：connect 用 url value 建立 EventSource，监听 message 与 done 事件，把返回的 text 追加到 #receive_<id> 容器并滚动 #chat_box 到底部，done 时关闭连接。

需要服务端 text/event-stream 接口；示例用结构示意。
