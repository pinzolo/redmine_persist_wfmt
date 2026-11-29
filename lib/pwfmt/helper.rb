module Pwfmt
  # helper module for using in views
  module Helper
    # formats that have 'jstoolbar/{format}.js' in Redmine
    TOOLBAR_FORMATS = %w[textile markdown common_mark].freeze

    def pwfmt_select_script(field_id, wiki_format)
      format = Pwfmt::Context.reserved_format_for(field_id) || wiki_format
      <<~_EOF_
        (function(doc, toolbar) {
          pwfmt.insertFormatHidden(doc, '#{field_id}', '#{format}');
          var formats = #{Redmine::WikiFormatting.formats_for_select};
          pwfmt.insertFormatSelector(doc, '#{field_id}', '#{format}', formats, toolbar, #{pwfmt_help_links.to_json});
        })(window.document, wikiToolbar);
      _EOF_
    end

    # help is a static file per format and language before Redmine 6.0
    def pwfmt_help_links
      langs = [current_language.to_s.downcase, 'en']
      Redmine::WikiFormatting.format_names.to_h do |format|
        files = langs.map { |lang| "help/#{lang}/wiki_syntax_#{format}.html" }
        file = files.find { |f| Rails.public_path.join(f).readable? }
        link = File.join(Redmine::Utils.relative_url_root, file) if file
        link ||= help_wiki_syntax_path(pwfmt_format: format) if respond_to?(:help_wiki_syntax_path)
        [format, link]
      end
    end

    def pwfmt_toolbar_scripts(wiki_format)
      formats = (TOOLBAR_FORMATS & Redmine::WikiFormatting.format_names.to_a) - [wiki_format]
      tags = formats.map do |format|
        javascript_include_tag("jstoolbar/#{format}") + javascript_tag("pwfmt.storeToolbarElements('#{format}');")
      end
      javascript_tag("pwfmt.storeToolbarElements('#{wiki_format}');") +
        safe_join(tags) +
        javascript_tag("pwfmt.restoreToolbarElements('#{wiki_format}');")
    end
  end
end
