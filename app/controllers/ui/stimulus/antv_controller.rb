module Ui
  class Stimulus::AntvController < Stimulus::BaseController
    # antv-bar：柱状图：继承 antv/base，在 Chart 上设置 type: interval 后 render()
    def antv_bar
    end
    # antv-line：折线图：继承 antv/base，编码 x=title / y=value、平滑曲线、y 轴千分位格式化，并显示数值标签
    def antv_line
      @data = [
        { title: '一月', value: 980 },
        { title: '二月', value: 1320 },
        { title: '三月', value: 1150 },
        { title: '四月', value: 1780 }
      ]
    end
    
    # antv-pie：饼图：stackY + theta 坐标，按 category 分色、value 决定占比，外部标签显示「分类: 数值」，图例在底部居中
    def antv_pie
      
    end
    # antv-line-multi：多序列折线图：按 symbol 分色，同时绘制 line 与 point 两种 mark，x=date / y=value
    def antv_line_multi
      
    end
    # antv-line-x：横向条形图：转置坐标、隐藏坐标轴、数值格式化成 ¥ 金额并带白色标签，style / labels values 预留给调用方传 G2 配置
    def antv_line_x
      
    end
  end
end
