# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require 'rake/version_task'
require 'bundler/gem_tasks'
require 'rspec/core/rake_task'
require 'rubocop/rake_task'
require 'yard'
require 'yard/rake/yardoc_task'
require 'random_org'

s = Gem::Specification.new do |spec|
  spec.name          = 'randomorg'
  spec.version       = RandomOrg::VERSION
  spec.authors       = ['Jan Lindblom']
  spec.email         = ['janlindblom@fastmail.fm']

  spec.summary       = 'Ruby-RandomOrg leverages the random.org API for true ' \
                       'random.'
  spec.description = 'Ruby-RandomOrg helps you make sure that random number ' \
                     'of yours really is, you know, random.'
  spec.homepage      = 'https://github.com/janlindblom/ruby-randomorg'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.3'

  spec.metadata = {
    'homepage_uri' => spec.homepage,
    'source_code_uri' => spec.homepage,
    'bug_tracker_uri' => "#{spec.homepage}/issues"
  }

  ignored_files = %w[.editorconfig .gitignore .rspec .rubocop.yml
                     .rubocop_todo.yml]
  spec.files = `git ls-files -z`.split("\x0").reject do |f|
    f.match(%r{^(bin|test|spec|features|\.vscode|\.github)/}) ||
      ignored_files.include?(f)
  end
  spec.bindir        = 'exe'
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_development_dependency 'dotenv', '~> 3.2'
  spec.add_development_dependency 'pry', '~> 0.16'
  spec.add_development_dependency 'rake', '~> 13.4'
  spec.add_development_dependency 'rspec', '~> 3.13'
  spec.add_development_dependency 'rspec_junit_formatter', '~> 0.8'
  spec.add_development_dependency 'rubocop', '~> 1.93'
  spec.add_development_dependency 'simplecov', '~> 1.3'
  spec.add_development_dependency 'solargraph', '~> 0.62'
  spec.add_development_dependency 'yard', '~> 0.9'
  spec.add_runtime_dependency 'version', '~> 1'
end

Rake::VersionTask.new do |task|
  task.with_gemspec = s
  task.with_git = false
end

RuboCop::RakeTask.new(:rubocop) do |task|
  task.patterns = ['lib/**/*.rb']
  task.fail_on_error = true
end

YARD::Rake::YardocTask.new do |t|
  t.files = ['lib/**/*.rb']
  t.stats_options = ['--list-undoc']
end

RSpec::Core::RakeTask.new(:spec)

desc 'Generate a coverage badge from the latest coverage report'
task :badge do
  sh 'simplecov', 'badge', '--output', 'coverage/coverage_badge_total.svg'
end

task default: %i[build yard rubocop spec]
