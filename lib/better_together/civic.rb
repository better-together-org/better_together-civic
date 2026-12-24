# frozen_string_literal: true

require 'better_together'
require 'better_together/civic/version'
require 'better_together/civic/engine' if defined?(Rails::Engine)

module BetterTogether
  # Civic and electoral features for Community Engine hosts.
  module Civic
    def self.table_name_prefix
      'better_together_civic_'
    end
  end
end
