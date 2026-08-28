FactoryBot.define do
  factory :post do
    title { "Test Post" }
    body { "This is a test post body." }
    association :user
  end
end