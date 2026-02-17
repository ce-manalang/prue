# frozen_string_literal: true

require_relative "prue/version"
require_relative "prue/avatar"
require_relative "prue/data"

module Prue
  class Error < StandardError; end

  # Class-level instance variables for the random number generator
  @@rng = Random.new

  # @param value [Integer] The value to seed the random number generator with.
  def self.seed=(value)
    @@rng = Random.new(value)
  end

  # Internal reader for the random number generator.
  # @return [Random] The current random number generator instance.
  def self.rng
    @@rng
  end
  # Returns a random avatar URL, optionally filtered by attributes.
  # @param filters [Hash] A hash of attributes to filter by.
  # @return [String, nil] An avatar URL or nil if no match is found.
  def self.avatar(filters = {})
    selected = _select_one(filters)
    selected&.url
  end

  # Returns a hash of persona data, optionally filtered by attributes.
  # @param filters [Hash] A hash of attributes to filter by.
  # @return [Hash, nil] A persona hash or nil if no match is found.
  def self.person(filters = {})
    selected = _select_one(filters)
    selected&.to_h
  end

  private

  # Selects one avatar from the manifest based on filters.
  # @param filters [Hash] A hash of attributes to filter by (e.g., { gender: :female }).
  # @return [Prue::Avatar, nil] A single matching avatar struct or nil.
  def self._select_one(filters = {})
    candidates = Prue::Data::MANIFEST

    filters.each do |key, value|
      candidates = candidates.select { |avatar| avatar[key] == value }
    end

    candidates.sample(random: rng)
  end
end
