# frozen_string_literal: true

module Schemas
  module V1
    module Credentials
      class CreateSchema < BaseSchema
        def schema
          {
            type: "object",
            properties: properties,
            required: [ "identity_id", *InputSchema.schema[:required] ],
            additionalProperties: false
          }
        end

        def properties
          {
            identity_id: { type: "string", description: "ID of the identity the credential belongs to, prefixed with idty_. Each identity can have only one credential", nullable: false },
            **InputSchema.new.properties
          }
        end
      end
    end
  end
end
