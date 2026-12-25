# frozen_string_literal: true

module Schemas
  module V1
    class RegisterIdentitySchema < BaseSchema
      def schema
        {
          type: "object",
          properties: properties,
          required: %w[identity credential],
          additionalProperties: false
        }
      end

      def properties
        {
          identity: CreateIdentitySchema.schema,
          credential: CredentialInputSchema.schema
        }
      end
    end
  end
end
