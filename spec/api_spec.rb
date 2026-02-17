# frozen_string_literal: true
require "spec_helper"

RSpec.describe "Prue Public API" do
  before { Prue.seed = 100 }

  describe ".person" do
    it "returns a hash with the correct keys" do
      persona = Prue.person
      expect(persona.keys).to contain_exactly(:name, :gender, :age_group, :url)
    end

    it "can be filtered" do
      persona = Prue.person(gender: :male)
      expect(persona[:gender]).to eq(:male)
    end

    it "returns nil if no match is found" do
      persona = Prue.person(gender: :cyborg)
      expect(persona).to be_nil
    end
  end

  describe ".avatar" do
    it "returns a URL string" do
      avatar_url = Prue.avatar
      expect(avatar_url).to be_a(String)
      expect(avatar_url).to start_with("https://")
    end

    it "can be filtered" do
      # With seed 100, the only :non_binary person is Kai
      avatar_url = Prue.avatar(age_group: :young_adult)
      expect(avatar_url).to include("kai.jpg")
    end

    it "returns nil if no match is found" do
      avatar_url = Prue.avatar(gender: :cyborg)
      expect(avatar_url).to be_nil
    end
  end
end
