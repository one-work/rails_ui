输入框/复选框通用动作：check() 反选并自动提交、checkedSubmit() 勾选即提交、form()/filter() 有值才提交、link() 用 GET 把值发给后端、blank() 聚焦时清空并在失焦时恢复、remove() 移除自身。

项目内最常以 form_with 的 data: { controller: "input" } 形式出现（160+ 处）。
