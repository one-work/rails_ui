module Ui
  class BaseController < ApplicationController
    before_action :set_doc

    private
    def set_doc
      @doc = Doc.find_by(controller_name: controller_name, action_name: action_name)
    end

  end
end
