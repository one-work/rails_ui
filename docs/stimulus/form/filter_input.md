筛选表单增强（继承 search-input）：submit() 提交前清掉同名的旧隐藏字段，submitButton() 只保留 data-item 列出的字段，confirm() 在两个日期都填好时自动提交日期区间筛选。

继承自 search-input，connect 会为 input target 绑定输入即提交，需要真实筛选接口；示例用结构示意。
