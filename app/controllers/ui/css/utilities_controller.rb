module Ui
  class Css::UtilitiesController < Css::BaseController

    # color：颜色工具函数 —— 生成色阶的 Sass 函数
    def color; end
    # controls：控件变量 —— 输入控件的公共 CSS 变量
    def controls; end
    # css-variables：CSS 变量工具 —— 注册与读取 Bulma CSS 变量
    def css_variables; end
    # derived-variables：派生变量 —— 根据主色派生反转色与色板
    def derived_variables; end
    # extends：Sass 占位选择器 —— block、control、delete 等公共样式占位符
    def extends; end
    # functions：Sass 函数 —— 颜色计算与列表处理函数
    def functions; end
    # initial-variables：初始变量 —— Bulma 的基础设计变量
    def initial_variables; end
    # mixins：Sass Mixins —— 尺寸、状态与变量注册 mixins
    def mixins; end
    # variables：派生变量表 —— 最终暴露给组件使用的变量
    def variables; end

  end
end
