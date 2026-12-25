# frozen_string_literal: true

require "rails_helper"

RSpec.describe V1::RegisterIdentity do
  describe ".perform" do
    subject(:register_identity) { described_class.perform(name:, email:, password:) }

    let(:name) { "John Doe" }
    let(:email) { "johndoe@test.com" }
    let(:password) { "password123" }

    it "creates a identity" do
      expect { register_identity }.to change(Identity, :count).by(1)
    end

    it "creates a credential" do
      expect { register_identity }.to change(Credential, :count).by(1)
    end

    it "returns the persisted identity" do
      expect(register_identity).to be_persisted.and have_attributes(name:)
    end

    it "links the credential with the identity" do
      expect(register_identity.credential.email).to eq(email)
    end

    it "activates the identity" do
      expect(register_identity.active).to be_truthy
    end
  end
end
