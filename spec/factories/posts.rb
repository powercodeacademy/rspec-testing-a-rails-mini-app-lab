FactoryBot.define do
  factory :post do
    title { "My Post Title" }
    body { "This is the body of the post." }
    association :user
  end
end
