# -*- encoding: utf-8 -*-
# stub: randomorg 1.0.0d ruby lib

Gem::Specification.new do |s|
  s.name = "randomorg".freeze
  s.version = "1.0.0d".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.metadata = { "bug_tracker_uri" => "https://github.com/janlindblom/ruby-randomorg/issues", "homepage_uri" => "https://github.com/janlindblom/ruby-randomorg", "source_code_uri" => "https://github.com/janlindblom/ruby-randomorg" } if s.respond_to? :metadata=
  s.require_paths = ["lib".freeze]
  s.authors = ["Jan Lindblom".freeze]
  s.bindir = "exe".freeze
  s.date = "2026-12-03"
  s.description = "Ruby-RandomOrg helps you make sure that random number of yours really is, you know, random.".freeze
  s.email = ["janlindblom@fastmail.fm".freeze]
  s.files = ["CODE_OF_CONDUCT.md".freeze, "Gemfile".freeze, "LICENSE.txt".freeze, "README.md".freeze, "Rakefile".freeze, "VERSION".freeze, "lib/random_org.rb".freeze, "lib/random_org/api_client.rb".freeze, "lib/random_org/api_error.rb".freeze, "lib/random_org/api_server_error.rb".freeze, "lib/random_org/argument_error.rb".freeze, "lib/random_org/basic.rb".freeze, "lib/random_org/configuration.rb".freeze, "lib/random_org/response.rb".freeze, "lib/random_org/response/blobs.rb".freeze, "lib/random_org/response/data.rb".freeze, "lib/random_org/response/decimal_fractions.rb".freeze, "lib/random_org/response/gaussians.rb".freeze, "lib/random_org/response/integer_sequences.rb".freeze, "lib/random_org/response/integers.rb".freeze, "lib/random_org/response/random_data.rb".freeze, "lib/random_org/response/strings.rb".freeze, "lib/random_org/response/usage.rb".freeze, "lib/random_org/response/uuids.rb".freeze, "lib/random_org/rng.rb".freeze, "lib/random_org/wrong_api_key_error.rb".freeze, "randomorg.gemspec".freeze]
  s.homepage = "https://github.com/janlindblom/ruby-randomorg".freeze
  s.licenses = ["MIT".freeze]
  s.required_ruby_version = Gem::Requirement.new(">= 3.3".freeze)
  s.rubygems_version = "3.5.22".freeze
  s.summary = "Ruby-RandomOrg leverages the random.org API for true random.".freeze

  s.specification_version = 4

  s.add_development_dependency(%q<dotenv>.freeze, ["~> 3.2".freeze])
  s.add_development_dependency(%q<pry>.freeze, ["~> 0.16".freeze])
  s.add_development_dependency(%q<rake>.freeze, ["~> 13.4".freeze])
  s.add_development_dependency(%q<rspec>.freeze, ["~> 3.13".freeze])
  s.add_development_dependency(%q<rspec_junit_formatter>.freeze, ["~> 0.8".freeze])
  s.add_development_dependency(%q<rubocop>.freeze, ["~> 1.93".freeze])
  s.add_development_dependency(%q<simplecov>.freeze, ["~> 1.3".freeze])
  s.add_development_dependency(%q<solargraph>.freeze, ["~> 0.62".freeze])
  s.add_development_dependency(%q<yard>.freeze, ["~> 0.9".freeze])
  s.add_runtime_dependency(%q<version>.freeze, ["~> 1".freeze])
end
