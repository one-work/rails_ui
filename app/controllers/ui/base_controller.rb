# frozen_string_literal: true

module Ui
  class BaseController < ApplicationController
    before_action :set_component, :set_stimulus

    private
    def set_component
      @component = Ui::ComponentCatalog.find(controller_name, action_name)
    end

    def set_stimulus
      @stimulus = RailsUi::StimulusHelper.entries[controller_name].find { |i| i[:name] == action_name }
    end

  end
end
