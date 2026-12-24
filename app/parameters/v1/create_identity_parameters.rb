# frozen_string_literal: true

module V1
  class CreateIdentityParameters < Ocean::Api::Parameters
    attribute :name, :string

    validates :name, presence: true
  end
end
