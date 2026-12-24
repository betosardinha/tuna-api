# frozen_string_literal: true

module V1
  class CreateCredential < Ocean::Api::BaseService
    private attr_reader :identity, :email, :password

    def initialize(identity:, email:, password:)
      @identity = identity
      @email = email
      @password = password
    end

    def perform
      ActiveRecord::Base.transaction do
        credential = Credential.create!(
          identity: identity,
          email: email,
          password: password
        )

        identity.activate!

        credential
      end
    end
  end
end
