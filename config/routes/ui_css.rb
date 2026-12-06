controller :animation do
  get :fade
  get :rotate
  get :slideshow
  get :typer
  get :view_transition
end

controller :base do
  get :choices
  get :generic
  get :global
  get :main
  get :minireset
  get :skeleton
end

controller :components do
  get :breadcrumb
  get :breadcrumb_ext
  get :card
  get :card_ext
  get :dropdown
  get :dropdown_ext
  get :events
  get :media
  get :media_ext
  get :menu
  get :menu_ext
  get :message
  get :modal
  get :modal_ext
  get :navbar
  get :navbar_ext
  get :pagination
  get :panel
  get :panel_ext
  get :tabs
  get :tabs_ext
  get :timeline
end

controller :elements do
  get :block
  get :box
  get :button
  get :button_ext
  get :content
  get :content_ext
  get :delete
  get :icon
  get :icon_ext
  get :image
  get :image_ext
  get :loader
  get :notification
  get :progress
  get :table
  get :table_ext
  get :tag
  get :tag_ext
  get :title
  get :title_ext
end

controller :expand do
  get :accordion
  get :bar
  get :bluetooth
  get :clipboard
  get 'color-input', to: 'expand#color_input', as: :color_input
  get :counter
  get :divider
  get :line
  get :money
  get :number_keyboard
  get :picture
  get :preview
  get :scroll
  get :search
  get :slide
  get :slide_y
  get :sortable
  get :tooltip
  get :turbo_frame
end

controller :form do
  get :button_to
  get 'checkbox-radio', to: 'form#checkbox_radio', as: :checkbox_radio
  get :checkbox_ext
  get :file
  get :file_ext
  get :general
  get 'input-textarea', to: 'form#input_textarea', as: :input_textarea
  get :radio_ext
  get :select
  get :select_ext
  get :shared
  get :switch
  get :tools
  get :tools_ext
end

controller :grid do
  get :cells_ext
  get :columns
  get :columns_ext
  get :grid
  get :grid_ext
end

controller :helpers do
  get 'aspect-ratio', to: 'helpers#aspect_ratio', as: :aspect_ratio
  get :background
  get :border
  get :border_ext
  get :color
  get :dot_ext
  get :drawable_ext
  get :flex
  get :flexbox
  get :float
  get :font_ext
  get :gap
  get :height
  get :other
  get :overflow
  get :popup_ext
  get :position
  get :position_ext
  get :radius_ext
  get :remove
  get :spacing
  get :spacing_ext
  get :typography
  get :typography_ext
  get :utils_ext
  get :visibility
  get :width
  get :zindex_ext
end

controller :layout do
  get :container
  get :footer
  get :hero
  get :hero_ext
  get :level
  get :level_ext
  get :section
end

controller :themes do
  get :dark
  get :light
  get :setup
end

controller :transition do
  get :translate
end

controller :utilities do
  get :controls
  get 'css-variables', to: 'utilities#css_variables', as: :css_variables
  get 'derived-variables', to: 'utilities#derived_variables', as: :derived_variables
  get :extends
  get :functions
  get 'initial-variables', to: 'utilities#initial_variables', as: :initial_variables
  get :mixins
  get :variables
end
