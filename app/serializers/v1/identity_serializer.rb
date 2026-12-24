# frozen_string_literal: true

module V1
  class IdentitySerializer < Ocean::Api::Serializers::RecordSerializer
    attributes :name
  end
end
