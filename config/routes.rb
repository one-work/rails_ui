# frozen_string_literal: true

Rails.app.routes.draw do
  namespace :ui, defaults: { business: 'ui' } do
    controller :home do
      get '/' => :index, as: :root
      get :swipe
    end

    # 通用组件 com（56 个组件）
    controller :com do
      get 'com/admin_actions' => :admin_actions, as: :com_admin_actions
      get 'com/alert' => :alert, as: :com_alert
      get 'com/animate_scroll' => :animate_scroll, as: :com_animate_scroll
      get 'com/animate_typer' => :animate_typer, as: :com_animate_typer
      get 'com/app' => :app, as: :com_app
      get 'com/appear_hidden' => :appear_hidden, as: :com_appear_hidden
      get 'com/appear_visible' => :appear_visible, as: :com_appear_visible
      get 'com/audio_player' => :audio_player, as: :com_audio_player
      get 'com/cable' => :cable, as: :com_cable
      get 'com/choice' => :choice, as: :com_choice
      get 'com/clipboard' => :clipboard, as: :com_clipboard
      get 'com/common' => :common, as: :com_common
      get 'com/computed_style' => :computed_style, as: :com_computed_style
      get 'com/count_down' => :count_down, as: :com_count_down
      get 'com/custom' => :custom, as: :com_custom
      get 'com/details' => :details, as: :com_details
      get 'com/dispatch_event' => :dispatch_event, as: :com_dispatch_event
      get 'com/draw_line' => :draw_line, as: :com_draw_line
      get 'com/enter_section' => :enter_section, as: :com_enter_section
      get 'com/fetch_auto' => :fetch_auto, as: :com_fetch_auto
      get 'com/fixed_width' => :fixed_width, as: :com_fixed_width
      get 'com/frame_reload' => :frame_reload, as: :com_frame_reload
      get 'com/geo' => :geo, as: :com_geo
      get 'com/gif' => :gif, as: :com_gif
      get 'com/history_back' => :history_back, as: :com_history_back
      get 'com/history' => :history, as: :com_history
      get 'com/hover' => :hover, as: :com_hover
      get 'com/mask' => :mask, as: :com_mask
      get 'com/notice' => :notice, as: :com_notice
      get 'com/page' => :page, as: :com_page
      get 'com/player' => :player, as: :com_player
      get 'com/preview' => :preview, as: :com_preview
      get 'com/print' => :print, as: :com_print
      get 'com/qy_login' => :qy_login, as: :com_qy_login
      get 'com/report' => :report, as: :com_report
      get 'com/scroll_next' => :scroll_next, as: :com_scroll_next
      get 'com/scroll' => :scroll, as: :com_scroll
      get 'com/search' => :search, as: :com_search
      get 'com/seats' => :seats, as: :com_seats
      get 'com/show' => :show, as: :com_show
      get 'com/showcase' => :showcase, as: :com_showcase
      get 'com/slide' => :slide, as: :com_slide
      get 'com/slide_y' => :slide_y, as: :com_slide_y
      get 'com/sticky_bottom' => :sticky_bottom, as: :com_sticky_bottom
      get 'com/swipe' => :swipe, as: :com_swipe
      get 'com/switch' => :switch, as: :com_switch
      get 'com/tabs' => :tabs, as: :com_tabs
      get 'com/time' => :time, as: :com_time
      get 'com/time_count' => :time_count, as: :com_time_count
      get 'com/tr_actions' => :tr_actions, as: :com_tr_actions
      get 'com/tree' => :tree, as: :com_tree
      get 'com/tree_remote' => :tree_remote, as: :com_tree_remote
      get 'com/video' => :video, as: :com_video
      get 'com/visit' => :visit, as: :com_visit
      get 'com/sortable' => :sortable, as: :com_sortable
      get 'com/sort' => :sort, as: :com_sort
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
