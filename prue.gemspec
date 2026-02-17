# frozen_string_literal: true

require_relative "lib/prue/version"

Gem::Specification.new do |spec|
  spec.name = "prue"
  spec.version = Prue::VERSION
  spec.authors = ['ce manalang']
  spec.email = ["cecillemanalang@gmail.com"]

  spec.summary       = "Generates persona data and avatar image URLs."
  spec.description   = "A Faker-style gem for generating soft illustrated people with matching metadata for seeds, tests, and demos."
  spec.homepage      = 'https://github.com/ce-manalang/prue.git'
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.metadata["allowed_push_host"] = 'https://rubygems.org'
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore .rspec spec/ .rubocop.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
