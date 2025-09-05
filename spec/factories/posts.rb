# (intentionally left blank for students to implement the Post factory)
FactoryBot.define do
  factory :posts do
    title { 'Test User' }
    body { 'the body' }
    association :user
  end
end
