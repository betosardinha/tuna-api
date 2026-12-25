# frozen_string_literal: true

module V1
  class CredentialsController < ApplicationController
    def create
      create_credential_parameters = V1::Credentials::CreateParameters.build!(params)
      identity = Identity.find_by_public_id!(create_credential_parameters.identity_id)

      credential = V1::CreateCredential.perform(
        identity: identity,
        email: create_credential_parameters.email,
        password: create_credential_parameters.password
      )

      head :created
    end
  end
end
