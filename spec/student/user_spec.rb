# spec/student/user_spec.rb
# Write your model specs for the User model here.

# Use describe and it blocks as shown in the lessons.
RSpec.describe User, type: :model do
  it { should have_many(:posts).dependent(:destroy) }
  it { should validate_presence_of(:name) }
  it { should validate_presence_of(:email) }
  it { should validate_uniqueness_of(:email) }

  describe 'validations' do
    let(:user) { FactoryBot.build(:user) }
    it 'is valid with valid attrs' do
      expect(user).to be_valid
    end

    it 'is invalid without name' do
      false_user = FactoryBot.build(:user, name: nil)
      expect(false_user).not_to be_valid
    end
  end
end
