# (intentionally left blank for students to implement the Post factory)
FactoryBot.define do
  factory :post do
    title { 'Test Post' }
    body { 'This is post content' }
    association :user
  end
end
