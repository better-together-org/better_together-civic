# frozen_string_literal: true

require 'rails_helper'

RSpec.describe BetterTogether::Civic::Engine do
  let(:root) { described_class.root }

  it 'is loaded into the host app before it initializes' do
    expect(Rails.application.config.paths['db/migrate'].to_a).to include(root.join('db/migrate').to_s)
  end

  it 'autoloads its app directories' do
    expect(ActiveSupport::Dependencies.autoload_paths).to include(root.join('app/models').to_s)
  end

  it 'prefixes its tables' do
    expect(BetterTogether::Civic.table_name_prefix).to eq('better_together_civic_')
  end

  it 'has the same translation keys in every locale', :aggregate_failures do
    keys = lambda do |locale|
      flatten = ->(hash, prefix) { hash.flat_map { |k, v| v.is_a?(Hash) ? flatten.call(v, "#{prefix}#{k}.") : "#{prefix}#{k}" } }
      flatten.call(YAML.load_file(root.join("config/locales/#{locale}.yml")).fetch(locale), '').sort
    end

    %w[es fr uk].each { |locale| expect(keys.call(locale)).to eq(keys.call('en')) }
  end
end
