# frozen_string_literal: true

require "rails_helper"

RSpec.describe V1::CreateCredential do
  describe ".perform" do
    subject(:new_credential) { described_class.perform(identity:, email:, password:) }

    let(:identity) { create(:identity) }
    let(:email) { "johndoe@test.com" }
    let(:password) { "password123" }

    it "creates a credential" do
      expect { new_credential }.to change(Credential, :count).by(1)
    end

    it "returns the persisted credential" do
      expect(new_credential).to be_persisted.and have_attributes(email:)
    end

    it "links the credential with the identity" do
      expect(new_credential.identity_id).to eq(identity.id)
    end

    it "activates the identity" do
      expect(new_credential.identity.active).to be_truthy
    end
  end
end
