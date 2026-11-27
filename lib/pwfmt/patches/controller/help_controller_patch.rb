module Pwfmt
  module Patches
    module Controller
      # This patch extends HelpController.
      # This patch enables to show wiki syntax help of selected format.
      module HelpControllerPatch
        # show help of selected format instead of setting
        def show_wiki_syntax
          template = pwfmt_help_template
          return super unless template

          render template: template, layout: nil
        end

        private

        def pwfmt_help_template
          wiki_format = params[:pwfmt_format]
          return unless Redmine::WikiFormatting.format_names.include?(wiki_format)

          name = ['wiki_syntax', params[:type], wiki_format].compact.join('_')
          langs = [current_language.to_s.downcase, 'en']
          templates = langs.map { |lang| "help/wiki_syntax/#{wiki_format}/#{lang}/#{name}" }
          templates.find { |template| lookup_context.exists?(template) }
        end
      end
    end
  end
end

HelpController.prepend(Pwfmt::Patches::Controller::HelpControllerPatch) if defined?(HelpController)
