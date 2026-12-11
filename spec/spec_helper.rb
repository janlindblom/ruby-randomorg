# frozen_string_literal: true

require 'simplecov'
require 'dotenv'
Dotenv.load

# The specs that talk to the live random.org API need an API key. Without one
# they are skipped and the coverage threshold is not enforced, so the suite
# can still be run (and run in CI) without a key.
api_key = ENV.fetch('RANDOM_ORG_API_KEY', nil)
online = !api_key.to_s.empty?

SimpleCov.start do
  formatter SimpleCov::Formatter::HTMLFormatter
  minimum_coverage 75 if online
end

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)

require 'random_org'

RandomOrg.configure do |config|
  config.api_key = api_key
end

RSpec.configure do |config|
  config.filter_run_excluding online: true unless online
end

shared_context 'online' do
  before(:context) do
    expect(api_key).to_not be_nil
    expect(api_key).to be_a String
    expect(api_key).to_not be_empty
    expect(RandomOrg.configuration.api_key).to eq api_key
  end
end
