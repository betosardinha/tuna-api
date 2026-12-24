# frozen_string_literal: true

module V1
  class CreateCredentialParameters < Ocean::Api::Parameters
    attribute :identity_id, :string
    attribute :email, :string
    attribute :password, :string

    validates :identity_id, :email, :password, presence: true
    validates :identity_id, format: { with: Identity.public_id_format }, allow_blank: true
    validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
    validates :password, length: { minimum: 8 }, allow_blank: true
    validate :email_not_taken

    private def email_not_taken
      errors.add(:email, :taken) if Credential.exists?(email:)
    end
  end
end
