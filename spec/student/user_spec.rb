# spec/student/user_spec.rb
# Write your model specs for the User model here.
RSpec.describe User, type: :model do
  it { should have_many(:posts).dependent(:destroy) }
  it { should validate_presence_of(:name) }
  it { should validate_presence_of(:email) }

  it 'valid the attributes' do
    user = FactoryBot.build(:user, name: 'Test User')
    expect(user).to be_valid
  end
end
# Use describe and it blocks as shown in the lessons.
