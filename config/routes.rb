# frozen_string_literal: true

Rails.app.routes.draw do
  namespace :ui, defaults: { business: 'ui' } do
    controller :home do
      get '/' => :index, as: :root
      get :swipe
    end

    controller :com do
      get :admin_actions
      get :alert
      get :animate_scroll
      get :animate_typer
      get :app
      get :appear
      get :appear_hidden
      get :appear_visible
      get :audio_player
      get :cable
      get :choice
      get :clipboard
      get :common
      get :computed_style
      get :count_down
      get :custom
      get :details
      get 'dispatch' => :dispatch_event
      get :draw_line
      get :enter_section
      get :fetch_auto
      get :fixed_width
      get :frame_reload
      get :geo
      get :gif
      get :history_back
      get :history
      get :hover
      get :marp
      get :mask
      get :notice
      get :page
      get :player
      get :preview
      get :print
      get :qy_login
      get :report
      get :scroll_next
      get :scroll
      get :search
      get :seats
      get :show
      get :showcase
      get :slide
      get :slide_y
      get :sticky_bottom
      get :stimulus_meta
      get :swipe
      get :switch
      get :tabs
      get :time
      get :time_count
      get :tr_actions
      get :tree
      get :tree_remote
      get :video
      get :visit
      get :sortable
      get :sort
    end

    controller :form do
      get :amap
      get :assign
      get :button_to
      get :check
      get :coeff
      get :color_range
      get :datetime
      get :enter
      get :equal
      get :field
      get :filter_input
      get :former
      get :indeterminate
      get :form
      get :input
      get :input_clone
      get :input_select
      get :keyboard
      get :modify
      get :picker
      get :picture
      get :picture_select
      get :qq_map
      get :search_input
      get :signature
      get :single_input
      get :sse
      get :sse_form
      get :sse_receive
      get :sse_send
      get :taxon
      get :time_range
      get :total
      get :typer
      get :typer_local
    end

    controller :bulma do
      get :auto_active
      get :bulma_dropdown
      get :menu
      get :menu_popup
      get :modal
      get :navbar
      get :popup
      get :skeleton
    end

    controller :antv do
      get :antv_bar
      get :antv_line
      get :antv_pie
      get :antv_line_multi
      get :antv_line_x
    end

    controller :calendar do
      get :calendar_month
    end

    controller :channels do
      get :log_channel
      get :notice_channel
      get :session_channel
      get :session_init_channel
      get :session_login_channel
      get :done
    end

    controller :turbo do
      get :frame_append
      get :frame_update
    end

    controller :wx do
      get :mini_program
      get :mp_message
      get :scan
      get :wechat
      get :wx_menu
      get :wx_share
      get :wxpay
    end

    controller :qy do
      get :open_data
      get :share_moment
    end

    controller :douyin do
      get :douyin_program
    end
  end

end
