require_relative '../system_test_case'

# This class tests that user can select wiki format of welcome text.
class WelcomeTextTest < Pwfmt::Testing::SystemTestCase
  setup do
    load_default_data
    sign_in_as_test_user
    User.where(login: 'test').update_all(admin: true)
  end

  def save_welcome_text_as(format)
    visit settings_path
    select_format('pwfmt-select-settings_welcome_text', format)
    find_by_id('settings_welcome_text').set(text_for(format))
    submit_form('#tab-content-general')
  end

  test 'view as textile in home page when welcome text is saved as textile' do
    Setting.text_formatting = markdown_format
    save_welcome_text_as('textile')
    visit home_path
    assert textile_include?('content')
  end

  test 'view as markdown in home page when welcome text is saved as markdown' do
    Setting.text_formatting = 'textile'
    save_welcome_text_as(markdown_format)
    visit home_path
    assert markdown_include?('content')
  end

  test 'markdown selected when editing welcome text saved as markdown' do
    Setting.text_formatting = 'textile'
    save_welcome_text_as(markdown_format)
    visit settings_path
    assert markdown_selected?('pwfmt-select-settings_welcome_text')
  end
end
