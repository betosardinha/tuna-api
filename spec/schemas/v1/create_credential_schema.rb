# frozen_string_literal: true

module Schemas
  module V1
    class CreateCredentialSchema < BaseSchema
      def schema
        {
          type: "object",
          properties: properties,
          required: [ "identity_id", *InputCredentialSchema.schema[:required] ],
          additionalProperties: false
        }
      end

      def properties
        {
          identity_id: { type: "string", description: "ID of the identity the credential belongs to, prefixed with idty_. Each identity can have only one credential", nullable: false },
          **InputCredentialSchema.new.properties
        }
      end
    end
  end
end
