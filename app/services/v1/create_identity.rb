# frozen_string_literal: true

module V1
  class CreateIdentity < Ocean::Api::BaseService
    private attr_reader :name

    def initialize(name:)
      @name = name
    end

    def perform
      Identity.create!(name: name)
    end
  end
end
