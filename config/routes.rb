# frozen_string_literal: true

Rails.app.routes.draw do
  namespace :ui, defaults: { business: 'ui' } do
    controller :home do
      get '/' => :index, as: :root
      get :swipe
    end
    namespace :stimulus do
      root 'home#index'
      draw :ui_js
    end
    namespace :css do
      root 'home#index'
      draw :ui_css
    end
  end

end
