require File.expand_path('../../../../test/test_helper', __dir__)

# This class tests that format removed from Redmine is read as its successor.
class StringPatchTest < ActiveSupport::TestCase
  # system tests of this plugin require database without fixtures.
  self.fixture_table_names = []

  def text_as(format)
    (+'**text**').tap { |text| text.wiki_format = format }
  end

  test 'registered format is kept' do
    Redmine::WikiFormatting.format_names.each do |format|
      assert_equal format, text_as(format).wiki_format
    end
  end

  test 'unknown format is kept' do
    assert_equal 'unknown', text_as('unknown').wiki_format
    assert_nil text_as(nil).wiki_format
  end

  test 'markdown is read as common_mark when markdown is removed' do
    skip if Redmine::WikiFormatting.format_names.include?('markdown')

    assert_equal 'common_mark', text_as('markdown').wiki_format
  end

  test 'markdown is rendered by common_mark when markdown is removed' do
    skip if Redmine::WikiFormatting.format_names.include?('markdown')

    assert_include '<strong>text</strong>', Redmine::WikiFormatting.to_html('textile', text_as('markdown'))
    assert_include '<b>text</b>', Redmine::WikiFormatting.to_html('textile', +'**text**')
  end
end
