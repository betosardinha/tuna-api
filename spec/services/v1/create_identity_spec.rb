# frozen_string_literal: true

require "rails_helper"

RSpec.describe V1::CreateIdentity do
  describe ".perform" do
    subject(:new_identity) { described_class.perform(name:) }

    let(:name) { "John Doe" }

    it "creates a identity" do
      expect { new_identity }.to change(Identity, :count).by(1)
    end

    it "returns the persisted identity" do
      expect(new_identity).to be_persisted.and have_attributes(name:)
    end
  end
end
