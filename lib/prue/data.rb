# typed: strict

module Prue
  # Contains the avatar dataset.
  module Data
    # The master list of all available avatars.
    # This is intentionally a small, curated set for the MVP.
    MANIFEST = [
      Prue::Avatar.new(name: "Ate Gili", gender: :female, age_group: :middle_aged, url: "https://keiko-s3.s3.us-east-2.amazonaws.com/ate+gili.jpg"),
      Prue::Avatar.new(name: "Lola Koring", gender: :female, age_group: :elder, url: "https://keiko-s3.s3.us-east-2.amazonaws.com/lola+koring.jpg"),
      Prue::Avatar.new(name: "Tito Boni", gender: :male, age_group: :middle_aged, url: "https://keiko-s3.s3.us-east-2.amazonaws.com/tito+boni.jpg"),
      Prue::Avatar.new(name: "Kuya Mando", gender: :male, age_group: :adult, url: "https://keiko-s3.s3.us-east-2.amazonaws.com/kuya+mando.jpg"),
      Prue::Avatar.new(name: "Kai", gender: :non_binary, age_group: :young_adult, url: "https://keiko-s3.s3.us-east-2.amazonaws.com/kai.jpg")
    ].freeze
  end
end
