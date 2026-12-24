# frozen_string_literal: true

require "swagger_helper"

RSpec.describe "Identities API", type: :request do
  path "/v1/identities/{id}" do
    get "retrieves an identity" do
      tags "Identity"
      operationId "getIdentity"
      consumes "application/json"
      produces "application/json"

      parameter name: :id, in: :path, type: :string

      response "200", "Valid identity" do
        let(:identity) { create(:identity) }
        let(:id) { identity.public_id }

        schema "$ref" => "#/components/schemas/identity"

        run_test! do
          expect(response.parsed_body["data"]).to include(
            "id" => identity.public_id,
            "name" => identity.name,
            "active" => identity.active
          )
        end
      end

      response "404", "Identity not found" do
        let(:id) { "idty_123" }

        schema "$ref" => "#/components/schemas/error"

        run_test! do
          expect(response.parsed_body["code"]).to eq("not_found")
        end
      end
    end
  end

  path "/v1/identities" do
    post "creates an identity" do
      tags "Identity"
      operationId "createIdentity"
      consumes "application/json"
      produces "application/json"

      parameter name: :params, in: :body, schema: { "$ref" => "#/components/schemas/create_identity" }

      let(:params) { { name: "Test User" } }

      response "201", "Create new user" do
        schema "$ref" => "#/components/schemas/identity"

        run_test! do
          expect(response.parsed_body["data"]).to include(
            "name" => params[:name],
            "active" => false
          )
        end
      end

      response "422", "User without name" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(name: nil) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "name", "code" => "blank") ]
          )
        end
      end
    end
  end
end
