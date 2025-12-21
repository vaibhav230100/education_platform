FactoryBot.define do
  factory :course do
    name { "Introduction to Testing" }
    description { "A concise course on testing Rails applications." }
    association :school
  end
end
