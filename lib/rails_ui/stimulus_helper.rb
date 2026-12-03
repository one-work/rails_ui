module RailsUi
  module StimulusHelper
    extend self

    def dirs
      Engine.root.join('app/javascripts/stimulus').children.select(&:directory?)
    end

    def entries
      dirs.each_with_object({}) do |dir, hash|
        hash.merge! dir.basename.to_s => dir.children.map { |i| i.basename.without_extname.to_s }
      end
    end

  end
end
