# spec/student/user_spec.rb
# Write your model specs for the User model here.
RSpec.describe User, type: :model do
  it { should have_many(:posts).dependent(:destroy) }
  it { should validate_presence_of(:name) }
  it { should validate_presence_of(:email) }

  it 'has valid attributes' do
    user = FactoryBot.build(:user)
    expect(user).to be_valid
  end
  it 'is invalid without a name' do
    user = FactoryBot.build(:user, name: nil)
    expect(user).not_to be_valid
    expect(user.errors[:name]).to include("can't be blank")
  end

  it 'is invalid without a email' do
    user = FactoryBot.build(:user, email: nil)
    expect(user).not_to be_valid
    expect(user.errors[:email]).to include("can't be blank")
  end
end
# Use describe and it blocks as shown in the lessons.
