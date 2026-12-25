# frozen_string_literal: true

module Schemas
  module V1
    module Identities
      class CreateSchema < BaseSchema
        def schema
          {
            type: "object",
            properties: properties,
            required: %w[name],
            additionalProperties: false
          }
        end

        def properties
          {
            name: { type: "string", description: "Name of the new identity", nullable: false }
          }
        end
      end
    end
  end
end
