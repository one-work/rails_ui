# frozen_string_literal: true

require 'yaml'
require 'cgi'

# Stimulus 组件文档加载器。
# 数据全部维护在 config/ui/components.yml，改完刷新页面即可生效。
module Ui
  class ComponentCatalog
    PATH = File.expand_path('../../../config/ui/components.yml', __dir__)
    MUTEX = Mutex.new

    DEFAULTS = {
      bundle: '', summary: '', snippet: '', note: '', usage: '', usage_code: '',
      targets: [], values: [], classes: [], actions: [], outlets: [],
      css: [], css_custom: [], css_missing: []
    }.freeze

    ESCAPED_KEYS = %i[snippet note usage_code].freeze

    class << self
      def all
        data[:flat]
      end

      def groups
        data[:catalog]
      end
      alias_method :catalog, :groups

      def group_labels
        data[:labels]
      end

      def group_intro
        data[:intro]
      end

      def find(group, action)
        groups.fetch(group.to_s, []).find { |item| item[:action] == action.to_s }
      end

      def path_for(group, action)
        "/ui/#{group}/#{action}"
      end

      private

      # 按 yml 的 mtime 缓存，开发环境改完 yml 刷新页面就能看到效果。
      def data
        MUTEX.synchronize do
          mtime = File.mtime(PATH)
          if @mtime != mtime || @data.nil?
            @data = build
            @mtime = mtime
          end
        end
        @data
      end

      def build
        source = YAML.safe_load_file(PATH)
        labels = {}
        intro = {}
        source.fetch('groups').each do |key, meta|
          labels[key] = meta['label']
          intro[key] = meta['intro']
        end

        catalog = {}
        flat = []
        source.fetch('components').each do |group, rows|
          catalog[group] = rows.map { |row| normalize(row, group) }
          flat.concat(catalog[group])
        end
        flat.each_with_index do |item, index|
          item[:prev] = index.zero? ? nil : link_for(flat[index - 1])
          item[:next] = index == flat.size - 1 ? nil : link_for(flat[index + 1])
        end

        { catalog: catalog, labels: labels, intro: intro, flat: flat }
      end

      def normalize(row, group)
        item = row.each_with_object({}) { |(key, value), result| result[key.to_sym] = value }
        item[:group] = group
        item[:action] ||= item[:identifier].tr('-', '_')
        item[:registered] = true unless item.key?(:registered)
        item[:live] = true unless item.key?(:live)
        DEFAULTS.each { |key, value| item[key] = value.dup unless item.key?(key) }
        ESCAPED_KEYS.each { |key| item[key] = CGI.escapeHTML(item[key].to_s) }
        item
      end

      def link_for(item)
        [item[:group], item[:action], item[:title]]
      end
    end
  end
end
