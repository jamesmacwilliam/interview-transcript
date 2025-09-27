FactoryBot.define do
  factory :transcript do
    user
    content { Faker::Lorem.paragraph }
    sequence(:nickname) {|n| "Transcript #{n}"}
  end
end
