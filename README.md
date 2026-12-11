# RandomOrg

[![CI](https://github.com/janlindblom/ruby-randomorg/actions/workflows/ci.yml/badge.svg)](https://github.com/janlindblom/ruby-randomorg/actions/workflows/ci.yml)
[![Gem](https://img.shields.io/gem/v/randomorg.png)](https://rubygems.org/gems/randomorg)
[![Documentation](https://img.shields.io/badge/docs-rubydoc.info-blue.png)](https://www.rubydoc.info/gems/randomorg)

Access true random numbers through the random.org API!

See https://random.org/ for the specifics of the random.org services and their [API](https://api.random.org/json-rpc/2/basic).

## Requirements

Ruby 3.3 or newer. That is the oldest supported Ruby version; the test suite also runs on Ruby 3.4 and 4.0.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'randomorg'
```

And then execute:

    $ bundle install

Or install it yourself as:

    $ gem install randomorg

## Usage

Before you can get your random numbers, you will need an API key. You can request one from here: https://api.random.org/api-keys

Then you need to configure the module with this key in order to use the service:

```ruby
RandomOrg.configure do |config|
  config.api_key = "YOUR_API_KEY"
end
```

After which you can use it in pretty much the same way as you would the SecureRandom library:

```ruby
> RandomOrg.random_number(100)
=> 78
> RandomOrg.base64
=> "r1nwqJksqKacn26UBI1GkQ=="
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `bundle exec rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

The specs that talk to the live random.org API need an API key. Put it in a `.env` file (`RANDOM_ORG_API_KEY=...`) or export it in your shell; without a key those specs are skipped. `bundle exec rake` runs the default task (build, documentation, RuboCop and specs), and `bundle exec rake badge` renders a coverage badge from the latest coverage report.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, bump the version in `VERSION` with `bundle exec rake version:bump:minor` (or `major`, `revision`, `pre`), commit the result, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and tags, and push the `.gem` file to [rubygems.org](https://rubygems.org).

### Branches

This project follows [git-flow](https://nvie.com/posts/a-successful-git-branching-model/): `master` holds released versions, `develop` is the integration branch, and work happens on `feature/*`, `release/*` and `hotfix/*` branches. The CI workflow runs on all of them.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/janlindblom/ruby-randomorg. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [Contributor Covenant](http://contributor-covenant.org) code of conduct.

## License

The gem is available as open source under the terms of the [MIT License](http://opensource.org/licenses/MIT).

Use of the random.org service and API is subject to their Terms and Conditions: https://www.random.org/terms/
