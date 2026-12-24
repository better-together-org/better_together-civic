# frozen_string_literal: true

# Shared setup for documentation screenshot specs, using Community Engine's screenshot engine (desktop and mobile,
# plain and annotated). The engine writes under its own root, which for an installed gem is not ours, so it is
# pointed at this repo. Use: require 'support/civic_screenshots' and include_context 'with civic screenshots'.
CIVIC_SCREENSHOT_ROOT = Pathname.new(File.expand_path('../../docs/screenshots', __dir__)).freeze unless defined?(CIVIC_SCREENSHOT_ROOT)

RSpec.shared_context 'with civic screenshots' do
  include BetterTogether::CapybaraFeatureHelpers

  before do
    stub_const('BetterTogether::CapybaraScreenshotEngine::SCREENSHOT_ROOT', CIVIC_SCREENSHOT_ROOT)
    skip 'Set RUN_DOCS_SCREENSHOTS=1 to generate documentation screenshots.' unless ENV['RUN_DOCS_SCREENSHOTS'] == '1'
  end

  def screenshot_metadata(flow:, role:)
    { locale: I18n.default_locale, role:, feature_set: 'civic', flow:, source_spec: self.class.metadata[:file_path] }
  end
end
