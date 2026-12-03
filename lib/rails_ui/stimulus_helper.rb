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

    def builder
      icons_hash.each do |kind, icons|
        builder = svg_builder
        defs = builder.doc.css('defs').first
        icons.uniq.sort.each do |icon|
          defs << svg_parse(icon, kind: kind)
        end
        r = Nokogiri::XML(builder.to_xml) { |doc| doc.default_xml.noblanks }.to_xml(NOKOGIRI_SAVE_OPTIONS.dup.merge(indent: 2))
        Rails.root.join('app/assets/images', "icons_#{kind}.svg").write r
      end
    end

    def copy(fill: 'red')
      icons_hash.each do |kind, icons|
        icons.uniq.sort.each do |icon|
          to = RailsUi.config.out_dir.join(kind, "#{icon}.svg")
          to.dirname.exist? || to.dirname.mkdir
          to.write svg_copy(icon, kind: kind, fill: fill)
        end
      end
    end

    def svg_copy(name, fill:, kind: 'light')
      svg_content = RailsUi.config.svg_dir.join(kind, "#{name}.svg").read
      xml = Nokogiri::XML(svg_content)
      xml.css('path').each do |path|
        path.set_attribute :fill, fill
      end
      xml.to_xml(NOKOGIRI_SAVE_OPTIONS.dup.merge(indent: 2))
    end

    def svg_parse(name, kind: 'regular')
      svg_content = RailsUi.config.svg_dir.join(kind, "#{name}.svg").read
      xml = Nokogiri::XML(svg_content)
      svg = xml.css('svg')[0]
      svg.clone.tap do |node|
        node.name = 'symbol'
        node.set_attribute :id, name
      end
    end

    def svg_builder
      Nokogiri::XML::Builder.new(encoding: 'UTF-8') do |xml|
        xml.svg(xmlns: 'http://www.w3.org/2000/svg', style: 'display: none') do |svg|
          svg.defs {}
        end
      end
    end

  end
end
