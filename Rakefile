# frozen_string_literal: true

require "bundler/gem_tasks"
require "rspec/core/rake_task"
require "rubocop/rake_task"

RSpec::Core::RakeTask.new(:spec)
RuboCop::RakeTask.new

# Custom task for releasing the gem
desc "Release the prue gem"
task :release do
  # Manual verification: Ensure version is correct before release
  # This is a human-driven checkpoint.
  puts "WARNING: Manually verify the version in lib/prue/version.rb before proceeding!"
  system("bundle exec rspec") # Run tests before building and pushing
  Rake::Task["build"].invoke
  Rake::Task["release:rubygem"].invoke # This task is provided by Bundler::GemHelper
end

task default: %i[spec rubocop]