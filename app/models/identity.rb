# frozen_string_literal: true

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
class Identity < ApplicationRecord
  include Ocean::Api::PublicIdentifiable

  public_prefix :idty

  has_one :credential, dependent: :destroy

  validates :name, presence: true
  validates :active, inclusion: { in: [ true, false ] }

  def activate!
    update!(active: true)
  end
end
