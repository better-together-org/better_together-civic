# frozen_string_literal: true

$LOAD_PATH.push File.expand_path('lib', __dir__)

require 'better_together/civic/version'

Gem::Specification.new do |spec|
  spec.name          = 'better_together-civic'
  spec.version       = BetterTogether::Civic::VERSION
  spec.authors       = ['Robert JJ Smith']
  spec.email         = ['rob@bettertogethersolutions.com']
  spec.summary       = 'Civic and electoral features for Better Together Community Engine.'
  spec.description   = 'Offices and mandates, parties, elections and public meetings as an extension of ' \
                       'Community Engine, for hosts that serve civic life.'
  spec.homepage      = 'https://github.com/better-together-org/better_together-civic'
  spec.license       = 'LGPL-3.0-or-later'
  spec.required_ruby_version = '>= 3.2' # rubocop:todo Gemspec/RequiredRubyVersion

  spec.files = Dir['app/**/*', 'config/locales/*.yml', 'config/routes.rb', 'db/migrate/*.rb', 'lib/**/*',
                   'README.md', 'CHANGELOG.md', 'LICENSE*']
  spec.require_paths = ['lib']

  spec.add_dependency 'better_together', '>= 0.11.0'
  spec.metadata['rubygems_mfa_required'] = 'true'
end
