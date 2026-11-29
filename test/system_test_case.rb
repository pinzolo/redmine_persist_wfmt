require 'application_system_test_case'
require_relative './test_helper'
require_relative './data_helper'
require_relative './macro'
require_relative './value'

module Pwfmt
  module Testing
    # Base class for this plugin's system test
    class SystemTestCase < ApplicationSystemTestCase
      include Pwfmt::Testing::DataHelper
      include Pwfmt::Testing::Macro
      include Pwfmt::Testing::Value

      # tests create their own data from default data, which cannot be loaded over fixtures.
      self.fixture_table_names = []

      driven_by :selenium, using: :headless_chrome, screen_size: [1440, 900]
    end
  end
end
