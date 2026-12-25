# frozen_string_literal: true

module Schemas
  module V1
    module Identities
      class RegisterSchema < BaseSchema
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
            identity: Identities::CreateSchema.schema,
            credential: Credentials::InputSchema.schema
          }
        end
      end
    end
  end
end
