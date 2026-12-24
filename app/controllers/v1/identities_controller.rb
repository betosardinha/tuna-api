# frozen_string_literal: true

module V1
  class IdentitiesController < ApplicationController
    def show
      identity = Identity.find_by_public_id!(params[:id])

      render json: identity, serializer: V1::IdentitySerializer
    end

    def create
      create_identity_params = V1::CreateIdentityParameters.build!(params)

      identity = V1::CreateIdentity.perform(name: create_identity_params.name)

      render status: :created, json: identity, serializer: V1::IdentitySerializer
    end
  end
end
