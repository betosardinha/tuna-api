# frozen_string_literal: true

module V1
  class CreateCredentialParameters < CredentialParameters
    attribute :identity_id, :string

    validates :identity_id, presence: true
    validates :identity_id, format: { with: Identity.public_id_format }, allow_blank: true
  end
end
