require_relative '../system_test_case'

# This class tests that user can select wiki format of news' description.
class NewsDescriptionTest < Pwfmt::Testing::SystemTestCase
  setup do
    load_default_data
    sign_in_as_test_user
    create_project
  end

  test 'textile initially selected in edit page when format setting is textile' do
    Setting.text_formatting = 'textile'
    visit new_project_news_path(project_id: project_id)
    assert textile_selected?('pwfmt-select-news_description')
  end

  test 'markdown initially selected in edit page when format setting is markdown' do
    Setting.text_formatting = markdown_format
    visit new_project_news_path(project_id: project_id)
    assert markdown_selected?('pwfmt-select-news_description')
  end

  test 'textile initially selected in index page when format setting is textile' do
    Setting.text_formatting = 'textile'
    visit project_news_index_path(project_id: project_id)
    find('a.icon-add').click
    assert textile_selected?('pwfmt-select-news_description')
  end

  test 'markdown initially selected in index page when format setting is markdown' do
    Setting.text_formatting = markdown_format
    visit project_news_index_path(project_id: project_id)
    find('a.icon-add').click
    assert markdown_selected?('pwfmt-select-news_description')
  end

  test 'view as textile in show page when news is saved as textile' do
    save_news_as('textile')
    visit news_path(News.first)
    assert textile_include?('content')
  end

  test 'view as markdown in show page when news is saved as markdown' do
    save_news_as(markdown_format)
    visit news_path(News.first)
    assert markdown_include?('content')
  end

  test 'view as own format in index page when news are saved with different format' do
    save_news_as('textile')
    save_news_as(markdown_format)
    visit project_news_index_path(project_id: project_id)
    assert textile_include?('content')
    assert markdown_include?('content')
  end

  test 'textile selected when editing news saved as textile' do
    Setting.text_formatting = markdown_format
    save_news_as('textile')
    visit edit_news_path(News.first)
    assert textile_selected?('pwfmt-select-news_description')
  end

  test 'markdown selected when editing news saved as markdown' do
    Setting.text_formatting = 'textile'
    save_news_as(markdown_format)
    visit edit_news_path(News.first)
    assert markdown_selected?('pwfmt-select-news_description')
  end

  test 'update format to markdown from textile' do
    Setting.text_formatting = 'textile'
    save_news_as('textile')
    visit edit_news_path(News.first)
    select_markdown('pwfmt-select-news_description')
    find_by_id('news_description').set(markdown_text)
    submit_form('#news-form')
    visit news_path(News.first)
    assert markdown_include?('content')
  end

  test 'update format to textile from markdown' do
    Setting.text_formatting = markdown_format
    save_news_as(markdown_format)
    visit edit_news_path(News.first)
    select_textile('pwfmt-select-news_description')
    find_by_id('news_description').set(textile_text)
    submit_form('#news-form')
    visit news_path(News.first)
    assert textile_include?('content')
  end

  test 'preview by selected format' do
    visit new_project_news_path(project_id: project_id)
    select_markdown('pwfmt-select-news_description')
    find_by_id('news_description').set(markdown_text)
    find('#news-form a.tab-preview').click
    wait_for_preview
    assert markdown_include?('preview_news_description')
    find('#news-form a.tab-edit').click
    select_textile('pwfmt-select-news_description')
    find_by_id('news_description').set(textile_text)
    find('#news-form a.tab-preview').click
    wait_for_preview
    assert textile_include?('preview_news_description')
  end
end
