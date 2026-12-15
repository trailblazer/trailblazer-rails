require File.expand_path("dummy/config/environment", __dir__)
require "rails/test_help"

require "minitest/autorun"
require "capybara/rails"

require "trailblazer/core"

Minitest::Spec.include(Trailblazer::Core::Utils::AssertEqual)
