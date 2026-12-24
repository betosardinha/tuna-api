# frozen_string_literal: true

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
class Credential < ApplicationRecord
  include Ocean::Api::PublicIdentifiable

  public_prefix :cred

  belongs_to :identity

  has_secure_password

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :identity_id, uniqueness: true
end
