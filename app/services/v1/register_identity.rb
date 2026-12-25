# frozen_string_literal: true

module V1
  class RegisterIdentity < Ocean::Api::BaseService
    private attr_reader :name, :email, :password

    def initialize(name:, email:, password:)
      @name = name
      @email = email
      @password = password
    end

    def perform
      ActiveRecord::Base.transaction do
        identity = CreateIdentity.perform(name:)
        CreateCredential.perform(identity:, email:, password:)

        identity
      end
    end
  end
end
