# frozen_string_literal: true

require 'spec_helper'

# JRuby and TruffleRuby have no Ractor at all; Ractor#value, which these
# examples rely on, came with Ruby 4.0.
ractor_value = defined?(Ractor) && Ractor.method_defined?(:value)

RSpec.describe 'Ractor compatibility', if: ractor_value do # rubocop:disable RSpec/DescribeClass
  around do |example|
    experimental = Warning[:experimental]
    Warning[:experimental] = false
    registry = ActionForm.external_validation_methods
    ActionForm.instance_variable_set(:@external_validation_methods, [:validates_custom])
    example.run
  ensure
    Warning[:experimental] = experimental
    ActionForm.instance_variable_set(:@external_validation_methods, registry)
  end

  it 'reads the version inside a non-main Ractor' do
    version = Ractor.new { ActionForm::VERSION::STRING }.value

    expect(version).to match(/\A\d+\.\d+\.\d+/)
  end

  it 'reads the external validation methods inside a non-main Ractor, once made shareable' do
    ActionForm.make_shareable!
    methods = Ractor.new { ActionForm.external_validation_methods }.value

    expect(methods).to eq([:validates_custom])
  end
end
