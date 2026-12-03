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
      get :dispatch_event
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

    # 表单组件 form（34 个组件）
    controller :form do
      get 'form/amap' => :amap, as: :form_amap
      get 'form/assign' => :assign, as: :form_assign
      get 'form/button_to' => :button_to, as: :form_button_to
      get 'form/check' => :check, as: :form_check
      get 'form/coeff' => :coeff, as: :form_coeff
      get 'form/color_range' => :color_range, as: :form_color_range
      get 'form/datetime' => :datetime, as: :form_datetime
      get 'form/enter' => :enter, as: :form_enter
      get 'form/equal' => :equal, as: :form_equal
      get 'form/field' => :field, as: :form_field
      get 'form/filter_input' => :filter_input, as: :form_filter_input
      get 'form/former' => :former, as: :form_former
      get 'form/indeterminate' => :indeterminate, as: :form_indeterminate
      get 'form/form' => :form, as: :form_form
      get 'form/input' => :input, as: :form_input
      get 'form/input_clone' => :input_clone, as: :form_input_clone
      get 'form/input_select' => :input_select, as: :form_input_select
      get 'form/keyboard' => :keyboard, as: :form_keyboard
      get 'form/modify' => :modify, as: :form_modify
      get 'form/picker' => :picker, as: :form_picker
      get 'form/picture' => :picture, as: :form_picture
      get 'form/picture_select' => :picture_select, as: :form_picture_select
      get 'form/qq_map' => :qq_map, as: :form_qq_map
      get 'form/search_input' => :search_input, as: :form_search_input
      get 'form/single_input' => :single_input, as: :form_single_input
      get 'form/sse' => :sse, as: :form_sse
      get 'form/sse_form' => :sse_form, as: :form_sse_form
      get 'form/sse_receive' => :sse_receive, as: :form_sse_receive
      get 'form/sse_send' => :sse_send, as: :form_sse_send
      get 'form/taxon' => :taxon, as: :form_taxon
      get 'form/time_range' => :time_range, as: :form_time_range
      get 'form/total' => :total, as: :form_total
      get 'form/typer' => :typer, as: :form_typer
      get 'form/typer_local' => :typer_local, as: :form_typer_local
    end

    # Bulma 组件 bulma（8 个组件）
    controller :bulma do
      get 'bulma/auto_active' => :auto_active, as: :bulma_auto_active
      get 'bulma/bulma_dropdown' => :bulma_dropdown, as: :bulma_bulma_dropdown
      get 'bulma/menu' => :menu, as: :bulma_menu
      get 'bulma/menu_popup' => :menu_popup, as: :bulma_menu_popup
      get 'bulma/modal' => :modal, as: :bulma_modal
      get 'bulma/navbar' => :navbar, as: :bulma_navbar
      get 'bulma/popup' => :popup, as: :bulma_popup
      get 'bulma/skeleton' => :skeleton, as: :bulma_skeleton
    end

    # 图表组件 antv（5 个组件）
    controller :antv do
      get 'antv/antv_bar' => :antv_bar, as: :antv_antv_bar
      get 'antv/antv_line' => :antv_line, as: :antv_antv_line
      get 'antv/antv_pie' => :antv_pie, as: :antv_antv_pie
      get 'antv/antv_line_multi' => :antv_line_multi, as: :antv_antv_line_multi
      get 'antv/antv_line_x' => :antv_line_x, as: :antv_antv_line_x
    end

    # 日历组件 calendar（1 个组件）
    controller :calendar do
      get 'calendar/calendar_month' => :calendar_month, as: :calendar_calendar_month
    end

    # Action Cable 组件 channels（6 个组件）
    controller :channels do
      get 'channels/log_channel' => :log_channel, as: :channels_log_channel
      get 'channels/notice_channel' => :notice_channel, as: :channels_notice_channel
      get 'channels/session_channel' => :session_channel, as: :channels_session_channel
      get 'channels/session_init_channel' => :session_init_channel, as: :channels_session_init_channel
      get 'channels/session_login_channel' => :session_login_channel, as: :channels_session_login_channel
      get 'channels/done' => :done, as: :channels_done
    end

    # Turbo 组件 turbo（2 个组件）
    controller :turbo do
      get 'turbo/frame_append' => :frame_append, as: :turbo_frame_append
      get 'turbo/frame_update' => :frame_update, as: :turbo_frame_update
    end

    # 微信组件 wx（7 个组件）
    controller :wx do
      get 'wx/mini_program' => :mini_program, as: :wx_mini_program
      get 'wx/mp_message' => :mp_message, as: :wx_mp_message
      get 'wx/scan' => :scan, as: :wx_scan
      get 'wx/wechat' => :wechat, as: :wx_wechat
      get 'wx/wx_menu' => :wx_menu, as: :wx_wx_menu
      get 'wx/wx_share' => :wx_share, as: :wx_wx_share
      get 'wx/wxpay' => :wxpay, as: :wx_wxpay
    end

    # 企业微信组件 qy（2 个组件）
    controller :qy do
      get 'qy/open_data' => :open_data, as: :qy_open_data
      get 'qy/share_moment' => :share_moment, as: :qy_share_moment
    end

    # 抖音小程序组件 douyin（1 个组件）
    controller :douyin do
      get 'douyin/douyin_program' => :douyin_program, as: :douyin_douyin_program
    end

    # 未注册组件 extra（3 个组件）
    controller :extra do
      get 'extra/appear' => :appear, as: :extra_appear
      get 'extra/marp' => :marp, as: :extra_marp
      get 'extra/signature' => :signature, as: :extra_signature
    end
  end

end
