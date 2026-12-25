# frozen_string_literal: true

module V1
  module Identities
    class RegisterParameters < Ocean::Api::Parameters
      attribute :identity, CreateParameters
      attribute :credential, Credentials::InputParameters

      validates :identity, :credential, presence: true
    end
  end
end
