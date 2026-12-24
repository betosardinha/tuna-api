# frozen_string_literal: true

require "rails_helper"

# == Schema Information
#
# Table name: credentials
#
#  id              :uuid             not null, primary key
#  email           :string           not null
#  password_digest :string           not null
#  verified_at     :datetime
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  identity_id     :uuid             not null
#
# Indexes
#
#  index_credentials_on_email        (email) UNIQUE
#  index_credentials_on_identity_id  (identity_id)
#
# Foreign Keys
#
#  fk_rails_...  (identity_id => identities.id)
#
RSpec.describe Credential, type: :model do
  subject(:credential) { build(:credential) }

  describe "associations" do
    it { is_expected.to belong_to(:identity) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).ignoring_case_sensitivity }
    it { is_expected.to allow_value("user@example.com").for(:email) }
    it { is_expected.not_to allow_values("user", "user@", "@example.com").for(:email) }

    context "when the identity already has a credential" do
      let(:existing) { create(:credential) }
      let(:duplicate) { build(:credential, identity_id: existing.identity.id) }

      before { duplicate.validate }

      it { expect(duplicate).not_to be_valid }
      it { expect(duplicate.errors).to be_of_kind(:identity_id, :taken) }
    end
  end

  describe "defaults" do
    it "is not active when created" do
      expect(create(:identity)).not_to be_active
    end
  end

  describe "email normalization" do
    it "strips spaces and downcases the email" do
      credential.email = "  User@Example.COM "
      expect(credential.email).to eq("user@example.com")
    end
  end
end
