# frozen_string_literal: true

module Schemas
  module V1
    module Identities
      class RecordSchema < BaseSchema
        def schema
          {
            type: "object",
            properties: properties,
            required: %w[id name active],
            additionalProperties: false
          }
        end

        def properties
          {
            id: { type: "string", description: "Identifier of the identity, prefixed with idty_", nullable: false },
            name: { type: "string", description: "Identity name", nullable: false },
            active: { type: "boolean", description: "Whether the identity is active. New identities are inactive until a credential is created", nullable: false }
          }
        end
      end
    end
  end
end
