FactoryBot.define do
  factory :enrollment do
    association :batch
    association :student, factory: :user, role: :student
    status { :pending }

    trait :pending do
      status { :pending }
    end

    trait :approved do
      status { :approved }
    end

    trait :denied do
      status { :denied }
    end
  end
end
