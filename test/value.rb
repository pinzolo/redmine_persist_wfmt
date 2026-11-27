module Pwfmt
  module Testing
    # Values are used in test.
    module Value
      def markdown_text
        '*This is markdown text.*'
      end

      def textile_text
        '*This is textile text.*'
      end

      def markdown_format
        Redmine::WikiFormatting.format_names.include?('markdown') ? 'markdown' : 'common_mark'
      end

      def text_for(format)
        format == 'textile' ? textile_text : markdown_text
      end

      def markdown_html
        '<em>This is markdown text.</em>'
      end

      def textile_html
        '<strong>This is textile text.</strong>'
      end

      def html_for(format)
        format == 'textile' ? textile_html : markdown_html
      end

      def project_id
        'test'
      end
    end
  end
end
