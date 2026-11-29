module Pwfmt
  module Patches
    module Ext
      # This patch extends String for setting self format.
      module StringPatch
        FORMAT_SUCCESSORS = { 'markdown' => 'common_mark' }.freeze

        # wiki format for itself
        attr_reader :wiki_format

        # a removed format is read as its successor, persisted value is left as it is.
        def wiki_format=(format)
          format = FORMAT_SUCCESSORS.fetch(format, format) unless Redmine::WikiFormatting.format_names.include?(format)
          @wiki_format = format
        end
      end
    end
  end
end

String.__send__(:include, Pwfmt::Patches::Ext::StringPatch)
