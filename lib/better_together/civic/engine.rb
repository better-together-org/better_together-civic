# frozen_string_literal: true

module BetterTogether
  module Civic
    # Adds the gem's app/, locales and migrations to the host app.
    class Engine < ::Rails::Engine
      engine_name 'better_together_civic'

      config.generators do |g|
        g.orm :active_record, primary_key_type: :uuid
        g.test_framework :rspec
        g.fixture_replacement :factory_bot, dir: 'spec/factories'
      end

      # Hosts that copy migrations (bin/rails better_together_civic:install:migrations) keep their copies;
      # everyone else runs the gem's in place.
      initializer 'better_together_civic.append_migrations' do |app|
        next if Dir.glob(app.root.join('db', 'migrate', '*.better_together_civic.rb')).any?

        config.paths['db/migrate'].existent_directories.each do |path|
          app.config.paths['db/migrate'] << path unless app.config.paths['db/migrate'].include?(path)
        end
      end
    end
  end
end
