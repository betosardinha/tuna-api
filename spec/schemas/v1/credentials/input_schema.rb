# frozen_string_literal: true

module Schemas
  module V1
    module Credentials
      class InputSchema < BaseSchema
        def schema
          {
            type: "object",
            properties: properties,
            required: %w[email password],
            additionalProperties: false
          }
        end

        def properties
          {
            email: { type: "string", format: "email", description: "Email used to log in, must be unique", nullable: false },
            password: { type: "string", format: "password", minLength: 8, description: "Password used to log in, at least 8 characters", nullable: false }
          }
        end
      end
    end
  end
end
