# frozen_string_literal: true

# == Schema Information
#
# Table name: credentials
#
#  id              :uuid             not null, primary key
#  email           :string           not null
#  password_digest :string           not null
#  verified_at     :datetime
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  identity_id     :uuid             not null
#
# Indexes
#
#  index_credentials_on_email        (email) UNIQUE
#  index_credentials_on_identity_id  (identity_id)
#
# Foreign Keys
#
#  fk_rails_...  (identity_id => identities.id)
#
FactoryBot.define do
  factory :credential do
    identity

    email { Faker::Internet.unique.email }
    password_digest { Faker::Internet.password }

    trait :verified do
      verified_at { Time.current }
    end
  end
end
