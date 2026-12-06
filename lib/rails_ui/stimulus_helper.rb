module RailsUi
  module StimulusHelper
    extend self

    def stimulus
      Engine.root.join('app/javascripts/stimulus').children.select(&:directory?)
    end

    def css
      Engine.root.join('app/stylesheets/bulma').children.select(&:directory?)
    end

    def entries
      stimulus.each_with_object({}) do |dir, hash|
        items = dir.children.map do |i|
          {
            path: i.relative_path_from(Engine.root).to_s,
            name: i.basename.without_extname.to_s.underscore
          }
        end
        # items.except('readme')
        #items.delete('base')
        hash.merge! dir.basename.to_s => items.sort_by { |i| i[:name] }
      end
    end

    def styles
      css.each_with_object({}) do |dir, hash|
        items = dir.children.reject { |i| i.basename.to_s.start_with?('_') }.map do |i|
          {
            path: i.relative_path_from(Engine.root).to_s,
            name: i.basename.without_extname.to_s.underscore
          }
        end

        hash.merge! dir.basename.to_s => items.sort_by { |i| i[:name] }
      end
    end

  end
end
