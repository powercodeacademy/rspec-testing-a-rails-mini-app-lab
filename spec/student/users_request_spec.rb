# spec/student/users_request_spec.rb
# Write your request specs for Users here.
RSpec.describe User, type: :model do
  it { should have_many(:posts).dependent(:destroy) }
  it { should validate_presence_of(:name) }
  it { should validate_presence_of(:email) }
end
# Use describe and it blocks as shown in the lessons.
