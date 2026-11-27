module Pwfmt
  module Testing
    # Capybara macros for system test
    module Macro
      def select_box_selected?(id, value)
        find_by_id(id).find("option[value=#{value}]").selected?
      end

      def markdown_selected?(select_box_id)
        select_box_selected?(select_box_id, markdown_format)
      end

      def textile_selected?(select_box_id)
        select_box_selected?(select_box_id, 'textile')
      end

      def select_format(select_box_id, format)
        find_by_id(select_box_id).select(select_text_for(format))
      end

      def select_textile(select_box_id)
        select_format(select_box_id, 'textile')
      end

      def select_markdown(select_box_id)
        select_format(select_box_id, markdown_format)
      end

      def html_include?(id, html)
        find_by_id(id)['innerHTML'].include?(html)
      end

      def markdown_include?(id)
        html_include?(id, html_for(markdown_format))
      end

      def textile_include?(id)
        html_include?(id, html_for('textile'))
      end

      def wait_for_preview
        sleep(2)
      end

      # wait until the response replaces the page.
      def submit_form(form, button = 'input[name=commit]')
        execute_script('window.pwfmtSubmitted = true')
        find("#{form} #{button}").click
        Timeout.timeout(Capybara.default_max_wait_time) do
          sleep(0.1) while evaluate_script('window.pwfmtSubmitted === true')
        end
      end

      def sign_in_as_test_user
        create_test_user

        visit signin_path
        find_by_id('username').set('test')
        find_by_id('password').set('foobarbaztest')
        submit_form('#login-form', 'input[name=login]')
      end

      def save_document_as(format)
        visit new_project_document_path(project_id: project_id)
        select_format('pwfmt-select-document_description', format)
        find_by_id('document_title').set('test')
        find_by_id('document_description').set(text_for(format))
        submit_form('#new_document')
      end

      def save_news_as(format)
        visit new_project_news_path(project_id: project_id)
        select_format('pwfmt-select-news_description', format)
        find_by_id('news_title').set('test')
        find_by_id('news_description').set(text_for(format))
        submit_form('#news-form')
      end

      def save_news_comment_as(format)
        visit news_path(News.first)
        find('a', text: 'Add a comment').click
        select_format('pwfmt-select-comment_comments', format)
        find_by_id('comment_comments').set(text_for(format))
        submit_form('#add_comment_form')
      end

      def save_project_as(format)
        visit new_project_path
        prj_id = "test_#{format}"
        select_format('pwfmt-select-project_description', format)
        find_by_id('project_name').set(prj_id)
        find_by_id('project_description').set(text_for(format))
        find_by_id('project_identifier').set(prj_id)
        submit_form('#new_project')
      end

      def save_message_as(format)
        visit new_board_message_path(Board.first)
        find_by_id('message_subject').set('test')
        find_by_id('message_content').set(text_for(format))
        select_format('pwfmt-select-message_content', format)
        submit_form('#message-form')
      end

      def save_wiki_page_as(format)
        visit "projects/#{project_id}/wiki"
        find_by_id('content_text').set(text_for(format))
        select_format('pwfmt-select-content_text', format)
        submit_form('#wiki_form')
      end

      def save_issue_as(format)
        visit new_project_issue_path(project_id: project_id)
        find_by_id('issue_subject').set('test')
        find_by_id('issue_description').set(text_for(format))
        select_format('pwfmt-select-issue_description', format)
        submit_form('#issue-form')
      end

      def save_journal_as(format)
        visit edit_issue_path(Issue.first)
        find_by_id('issue_notes').set(text_for(format))
        select_format('pwfmt-select-issue_notes', format)
        submit_form('#issue-form')
      end
    end
  end
end
