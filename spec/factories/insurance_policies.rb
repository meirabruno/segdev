FactoryBot.define do
  factory :insurance_policy do
    number { Faker::Number.number(digits: 12) }
    status { 'draft' }
    start_date { DateTime.now }
    end_date { DateTime.now + 1.year }
    user
  end

  trait :active do
    status { 'active' }
  end

  trait :inactive do
    status { 'inactive' }
  end
end
