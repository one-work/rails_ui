module RailsUi
  module StimulusHelper
    extend self

    def dirs
      Engine.root.join('app/javascripts/stimulus').children.select(&:directory?)
    end

    def entries
      dirs.each_with_object({}) do |dir, hash|
        items = dir.children.map { |i| i.basename.without_extname.to_s.underscore }
        items.delete('readme')
        items.delete('base')
        hash.merge! dir.basename.to_s => items.sort
      end
    end

  end
end
