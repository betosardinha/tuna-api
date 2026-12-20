require 'rails_helper'

RSpec.describe ApplicationController do
  it { expect(described_class.superclass).to eq(ActionController::API) }
  it { expect(described_class.ancestors).to include(Ocean::Api::ErrorHandling) }
end
