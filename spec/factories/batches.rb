FactoryBot.define do
  factory :batch do
    name { "Batch #{Faker::Alphanumeric.alphanumeric(number: 4).upcase}" }
    start_date { Date.current }
    end_date { 6.months.from_now }
    association :course

    trait :past do
      start_date { 6.months.ago }
      end_date { 1.month.ago }
    end

    trait :future do
      start_date { 1.month.from_now }
      end_date { 7.months.from_now }
    end

    trait :with_students do
      transient do
        students_count { 3 }
      end

      after(:create) do |batch, evaluator|
        create_list(:enrollment, evaluator.students_count, :approved, batch: batch)
      end
    end
  end
end
