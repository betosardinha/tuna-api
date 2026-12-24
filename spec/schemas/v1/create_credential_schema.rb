# frozen_string_literal: true

module Schemas
  module V1
    class CreateCredentialSchema < BaseSchema
      def schema
        {
          type: "object",
          properties: properties,
          required: %w[identity_id email password],
          additionalProperties: false
        }
      end

      def properties
        {
          identity_id: { type: "string", description: "ID of the identity the credential belongs to, prefixed with idty_. Each identity can have only one credential", nullable: false },
          email: { type: "email", description: "Email used to log in, must be unique", nullable: false },
          password: { type: "password", minLength: 8, description: "Password used to log in, at least 8 characters", nullable: false }
        }
      end
    end
  end
end
