FactoryBot.define do
  factory :post do
    title { 'Test User' }
    body { 'the body' }
    association :user
  end
end
