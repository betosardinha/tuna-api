require 'rails_helper'

RSpec.describe ApplicationRecord do
  it { expect(described_class.superclass).to eq(ActiveRecord::Base) }
end
