# spec/student/post_spec.rb
# Write your model specs for the Post model here.

# Use describe and it blocks as shown in the lessons.
RSpec.describe Post, type: :model do
  it { should belong_to(:user) }
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:body) }

  describe 'validations' do
    let(:post) { FactoryBot.build(:post) }

    it 'is valid with valid attrs' do
      expect(post).to be_valid
    end

    it 'is invalid without body' do
      bad_post = FactoryBot.build(:post, body: nil)
      expect(bad_post).not_to be_valid
    end
  end
end
