# frozen_string_literal: true

module V1
  module Identities
    class CreateParameters < Ocean::Api::Parameters
      attribute :name, :string

      validates :name, presence: true
    end
  end
end
