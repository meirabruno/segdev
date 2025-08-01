FactoryBot.define do
  factory :user do
    name            { Faker::Name.name }
    email           { Faker::Internet.email }
    password        { 'Test1234' }
    role            { 'user' }
  end

  trait :admin do
    role { 'admin' }
  end

  trait :operator do
    role { 'operator' }
  end
end
