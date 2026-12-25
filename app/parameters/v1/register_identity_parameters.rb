# frozen_string_literal: true

module V1
  class RegisterIdentityParameters < Ocean::Api::Parameters
    attribute :identity, CreateIdentityParameters
    attribute :credential, CredentialParameters

    validates :identity, :credential, presence: true
  end
end
