require "rails_helper"

# Reusable request and response schemas, e.g. spec/schemas/v1/user_schema.rb.
# Loaded first so they can be registered under components.schemas below.
Rails.root.glob("spec/schemas/**/*.rb").sort_by(&:to_s).each { |f| require f }

RSpec.configure do |config|
  # Folder where `make swagger` writes the OpenAPI files.
  config.openapi_root = Rails.root.join("swagger").to_s

  # One entry per OpenAPI document. Request specs are added to the first one
  # unless their root example group sets `openapi_spec: "v2/swagger.yaml"`.
  config.openapi_specs = {
    "v1/swagger.yaml" => {
      openapi: "3.0.1",
      info: {
        title: "API V1",
        version: "v1"
      },
      paths: {},
      components: {
        # Response bodies, used in specs with `schema "$ref" => "#/components/schemas/error"`.
        # Register resources here too, e.g.
        #   user: Ocean::Api::Schemas::RecordSchema.build(UserSchema.new),
        #   users: Ocean::Api::Schemas::ListSchema.build(UserSchema.new),
        schemas: {
          error: Ocean::Api::Schemas::ErrorSchema.new.schema
        },
        # Use in specs with `security [ bearer_auth: [] ]` and `let(:Authorization) { "Bearer #{token}" }`.
        # rswag only sends the Authorization header for schemes defined here.
        securitySchemes: {
          bearer_auth: { type: :http, scheme: :bearer }
        }
      },
      servers: [
        { url: "http://localhost:3000", description: "Development" }
      ]
    }
  }

  config.openapi_format = :yaml
end
