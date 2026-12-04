module Ui
  module Model::Doc
    extend ActiveSupport::Concern
    include Com::Ext::Markdown

    included do
      attribute :path, :string
      attribute :controller_name, :string
      attribute :action_name, :string
      attribute :note, :string
      attribute :synced_at, :datetime

      before_validation :sync_doc
    end

    def identifier
      action_name.split('_').join('-')
    end

    def sync_doc
      md_file = RailsUi::Engine.root.join('docs/stimulus', controller_name, "#{action_name}.md")
      if md_file.exist?
        self.markdown = md_file.read
      end
    end

    class_methods do

      def sync(now = Time.current)
        RailsUi::StimulusHelper.entries.each do |controller_name, action_names|
          action_names.each do |action_name|
            subject = self.find_or_initialize_by(controller_name: controller_name, action_name: action_name[:name])
            subject.path = action_name[:path]
            subject.synced_at = now
            subject.save
          end
        end
        where(synced_at: ...now).delete_all
      end

    end

  end
end
