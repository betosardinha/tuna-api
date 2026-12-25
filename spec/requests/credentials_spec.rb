# frozen_string_literal: true

require "swagger_helper"

RSpec.describe "Credentials API", type: :request do
  path "/v1/credentials" do
    post "creates an credential" do
      tags "Credential"
      operationId "createCredential"
      consumes "application/json"
      produces "application/json"

      parameter name: :params, in: :body, schema: { "$ref" => "#/components/schemas/credential_create" }

      let(:identity) { create(:identity) }
      let(:params) do
        {
          identity_id: identity.public_id,
          email: "johndoe@test.com",
          password: "password123"
        }
      end

      response "201", "Create new credential" do
        run_test!
      end

      response "404", "Credential with identity not found" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(identity_id: build(:identity, id: SecureRandom.uuid).public_id) }

        run_test! do
          expect(response.parsed_body["code"]).to eq("not_found")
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

      response "422", "Credential with invalid identity id" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(identity_id: "test_123ß") }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "identity_id", "code" => "invalid") ]
          )
        end
      end


      response "422", "Credential without email" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(email: nil) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "email", "code" => "blank") ]
          )
        end
      end

      response "422", "Credential without password" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(password: nil) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "password", "code" => "blank") ]
          )
        end
      end

      response "422", "Credential with invalid email" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(email: "test") }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "email", "code" => "invalid") ]
          )
        end
      end

      response "422", "Credential with already used email" do
        schema "$ref" => "#/components/schemas/error"

        let!(:credential) { create(:credential) }
        let(:params) { super().merge(email: credential.email) }

        run_test! do
          expect(response.parsed_body).to include(
            "code" => "validation_failed",
            "errors" => [ hash_including("attribute" => "email", "code" => "taken") ]
          )
        end
      end

      response "422", "Credential with password too long" do
        schema "$ref" => "#/components/schemas/error"

        let(:params) { super().merge(password: "a" * 100) }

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
