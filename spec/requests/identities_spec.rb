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

      parameter name: :params, in: :body, schema: { "$ref" => "#/components/schemas/identity_create" }

      let(:params) { { name: "John Doe" } }

      response "201", "Create new identity" do
        schema "$ref" => "#/components/schemas/identity"

        run_test! do
          expect(response.parsed_body["data"]).to include(
            "name" => params[:name],
            "active" => false
          )
        end
      end

      response "422", "Identity without name" do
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

  path "/v1/identities/register" do
    post "creates an identity and its credential" do
      tags "Identity"
      operationId "registerIdentity"
      consumes "application/json"
      produces "application/json"

      parameter name: :params, in: :body, schema: { "$ref" => "#/components/schemas/identity_register" }

      let(:params) do
        {
          identity: {
            name: "John Doe"
          },
          credential: {
            email: "johndoe@test.com",
            password: "password123"
          }
        }
      end

      response "201", "Create new identity" do
        schema "$ref" => "#/components/schemas/identity"

        run_test! do
          expect(response.parsed_body["data"]).to include(
            "name" => params[:identity][:name],
            "active" => true
          )
        end
      end

      response "409", "Credential created concurrently with same email" do
        schema "$ref" => "#/components/schemas/error"

        before do
          allow(V1::CreateCredential).to receive(:perform).and_raise(ActiveRecord::RecordNotUnique)
        end

        run_test! do
          expect(response.parsed_body["code"]).to eq("conflict")
        end
      end

      response "422", "Identity without name" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().deep_merge(identity: { name: nil }) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "identity.name", "code" => "blank") ]
          )
        end
      end

      response "422", "Credential without email" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().deep_merge(credential: { email: nil }) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "credential.email", "code" => "blank") ]
          )
        end
      end

      response "422", "Credential without password" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().deep_merge(credential: { password: nil }) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "credential.password", "code" => "blank") ]
          )
        end
      end

      response "422", "Credential with invalid email" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().deep_merge(credential: { email: "test" }) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "credential.email", "code" => "invalid") ]
          )
        end
      end

      response "422", "Credential with already used email" do
        schema "$ref" => "#/components/schemas/error"

        let!(:credential) { create(:credential) }
        let(:params) { super().deep_merge(credential: { email: credential.email }) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "credential.email", "code" => "taken") ]
          )
        end
      end

      response "422", "Credential with password too long" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().deep_merge(credential: { password: "a" * 100 }) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "password", "code" => "password_too_long") ]
          )
        end
      end
    end
  end
end
