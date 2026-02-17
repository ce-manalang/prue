# Prue

[![Gem Version](https://badge.fury.io/rb/prue.svg)](https://badge.fury.io/rb/prue)
[![Build Status](https://github.com/your-username/prue/workflows/Ruby/badge.svg)](https://github.com/your-username/prue/actions)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Philosophy/Vision

Prue is more than just a random data generator; it's a tool designed to provide developers with **realistic, diverse, and seedable persona data** for testing and prototyping. Inspired by Faker, Prue focuses specifically on avatar generation, ensuring that every persona created feels authentic and consistent across various attributes like gender, age, and style.

Our vision is to empower developers to build and test applications with a strong sense of user representation, avoiding generic placeholders. By offering a rich, yet controllable, set of avatar data, Prue aims to facilitate inclusive design and robust testing from the earliest stages of development. The artistic goal is to move beyond simple "user1," "user2" to a nuanced representation of individuals, making mock data feel alive.

## Avatar Showcase

![Avatar Showcase](assets/avatar_showcase.gif)

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'prue'
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install prue
```

## Usage

Prue provides a simple API to generate diverse avatar data.

### Basic Usage

Generate a random avatar:

```ruby
require 'prue'

avatar = Prue.avatar
puts avatar.inspect
# => #<Prue::Avatar:0x... @gender=:female, @age_group=:adult, @ethnicity=:asian, ...>
```

### Filtering for Specific Personas

You can filter avatars based on various criteria:

```ruby
# This is an example of filtering for a specific persona.
# Example: Female adult avatar
female_adult_avatar = Prue.avatar(gender: :female, age_group: :adult)
puts female_adult_avatar.inspect

# Example: Male teenager avatar with specific ethnicity
male_teen_avatar = Prue.avatar(gender: :male, age_group: :teen, ethnicity: :hispanic)
puts male_teen_avatar.inspect

# Example: Non-binary child avatar
non_binary_child_avatar = Prue.avatar(gender: :non_binary, age_group: :child)
puts non_binary_child_avatar.inspect
```

### Handling No Matches (nil return)

If your filters are too restrictive and no matching avatar can be found, `Prue.avatar` will return `nil`:

```ruby
# Example: A highly specific, potentially non-existent persona
rare_avatar = Prue.avatar(gender: :robot, age_group: :ancient) # Assuming :robot and :ancient don't exist
if rare_avatar.nil?
  puts "No avatar found for the specified criteria. Consider broadening your search!"
else
  puts rare_avatar.inspect
end
```

### Integration with Rails (db/seeds.rb)

Prue is excellent for populating your development or test databases with rich, realistic user data. Here's how you might use it in your `db/seeds.rb` file:

```ruby
# db/seeds.rb
require 'prue'

puts "Seeding users with Prue avatars..."

5.times do
  # Generate a random avatar for each user
  avatar_data = Prue.avatar.to_h

  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.email,
    # Assign avatar attributes directly
    gender: avatar_data[:gender],
    age_group: avatar_data[:age_group],
    ethnicity: avatar_data[:ethnicity],
    # You might also store a reference to the avatar image path if your app uses one
    avatar_image_url: "https://example.com/avatars/#{avatar_data[:id]}.png"
  )
end

puts "Seeded #{User.count} users with Prue avatars."
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `lib/prue/version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/prue. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/[USERNAME]/prue/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the Prue project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/[USERNAME]/prue/blob/main/CODE_OF_CONDUCT.md).
