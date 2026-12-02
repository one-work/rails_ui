# frozen_string_literal: true

module Ui
  class BaseController < ApplicationController
    before_action :set_component

    private

    # 每个组件的文档数据由 Ui::ComponentCatalog 统一提供，
    # 视图只负责写该组件的实时示例。
    def set_component
      @component = Ui::ComponentCatalog.find(controller_name, action_name)
    end
  end
end
