# frozen_string_literal: true

require "rails_helper"

# == Schema Information
#
# Table name: identities
#
#  id         :uuid             not null, primary key
#  active     :boolean          default(FALSE), not null
#  name       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
RSpec.describe Identity, type: :model do
  subject(:identity) { build(:identity) }

  describe "associations" do
    it { is_expected.to have_one(:credential).dependent(:destroy) }
  end


  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
  end

  describe "defaults" do
    it "is not active when created" do
      expect(create(:identity)).not_to be_active
    end
  end
end
