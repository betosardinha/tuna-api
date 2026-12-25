# frozen_string_literal: true

# Request and response schemas registered under components.schemas in v1/swagger.yaml.
# Use in specs with `schema "$ref" => "#/components/schemas/error"`.
# Register resources here too, e.g.
#   user: Ocean::Api::Schemas::RecordSchema.schema(UserSchema),
#   users: Ocean::Api::Schemas::ListSchema.schema(UserSchema),

module Schemas
  module V1
    class Components
      def self.schemas
        {
          error: Ocean::Api::Schemas::ErrorSchema.schema,

          identity: Ocean::Api::Schemas::RecordSchema.schema(IdentitySchema),
          identities: Ocean::Api::Schemas::ListSchema.schema(IdentitySchema),
          create_identity: CreateIdentitySchema.schema,
          register_identity: RegisterIdentitySchema.schema,

          create_credential: CreateCredentialSchema.schema
        }
      end
    end
  end
end
