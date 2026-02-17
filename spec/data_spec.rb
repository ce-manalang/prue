# frozen_string_literal: true

require "prue"

RSpec.describe Prue::Data do
  describe "MANIFEST" do
    it "is a frozen array" do
      expect(described_class::MANIFEST).to be_an(Array)
      expect(described_class::MANIFEST).to be_frozen
    end

    it "contains Prue::Avatar structs" do
      expect(described_class::MANIFEST.first).to be_an_instance_of(Prue::Avatar)
    end

    it "Avatar structs have correct attributes" do
      avatar = described_class::MANIFEST.first
      expect(avatar).to respond_to(:name)
      expect(avatar).to respond_to(:gender)
      expect(avatar).to respond_to(:age_group)
      expect(avatar).to respond_to(:url)
    end

    it "includes at least one non_binary gender" do
      genders = described_class::MANIFEST.map(&:gender)
      expect(genders).to include(:non_binary)
    end
  end
end
