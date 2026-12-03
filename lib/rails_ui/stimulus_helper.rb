module RailsUi
  module StimulusHelper
    extend self

    def dirs
      Engine.root.join('app/javascripts/stimulus').children.select(&:directory?)
    end

    def entries
      dirs.each_with_object({}) do |dir, hash|
        items = dir.children.map do |i|
          {
            path: i.relative_path_from(Engine.root).to_s,
            name: i.basename.without_extname.to_s.underscore
          }
        end
        # items.except('readme')
        #items.delete('base')
        hash.merge! dir.basename.to_s => items
      end
    end

  end
end
