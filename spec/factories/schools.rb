FactoryBot.define do
  factory :school do
    sequence(:name) { |n| "School #{n}" }
    address { Faker::Address.full_address }
    phone { Faker::PhoneNumber.phone_number }
    email { Faker::Internet.email }
  end
end
