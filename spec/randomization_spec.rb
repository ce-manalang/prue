# frozen_string_literal: true
require "spec_helper"

RSpec.describe "Prue.seed=" do
  it "produces deterministic results when seeded" do
    Prue.seed = 123
    first_run_sample = Prue::Data::MANIFEST.sample(5, random: Prue.rng)

    Prue.seed = 123
    second_run_sample = Prue::Data::MANIFEST.sample(5, random: Prue.rng)

    expect(first_run_sample.map(&:name)).to eq(second_run_sample.map(&:name))
  end

  it "produces different results with different seeds" do
    Prue.seed = 123
    first_run_sample = Prue::Data::MANIFEST.sample(5, random: Prue.rng)

    Prue.seed = 456
    second_run_sample = Prue::Data::MANIFEST.sample(5, random: Prue.rng)

    expect(first_run_sample.map(&:name)).not_to eq(second_run_sample.map(&:name))
  end
end
