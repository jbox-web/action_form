# frozen_string_literal: true

# require external dependencies
require 'zeitwerk'

# load zeitwerk
Zeitwerk::Loader.for_gem.tap do |loader| # rubocop:disable Style/SymbolProc
  loader.setup
end

module ActionForm
  require_relative 'action_form/engine'

  def self.external_validation_methods
    @external_validation_methods ||= []
  end

  # Freezes the registry so that every Ractor can read it: nothing can be
  # registered afterwards. JRuby and TruffleRuby have no Ractor.
  def self.make_shareable!
    Ractor.make_shareable(external_validation_methods) if defined?(Ractor)
  end

  def self.rails_buggy?
    Rails.gem_version >= Gem::Version.new('7.0.3')
  end
end
