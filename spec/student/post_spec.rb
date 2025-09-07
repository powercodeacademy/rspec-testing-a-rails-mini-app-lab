# spec/student/post_spec.rb]
# Write your model specs for the Post model here.
RSpec.describe Post, type: :model do
  let(:user) { FactoryBot.create(:user) }
  let(:post) { FactoryBot.build(:post) }

  it { should belong_to(:user) }
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:body) }

  it 'has valid attributes' do
    post = FactoryBot.build(:post)
    expect(post).to be_valid
  end

  it 'is invalid without a title' do
    post.title = nil
    expect(post).not_to be_valid
    expect(post.errors[:title]).to include("can't be blank")
  end

  it 'is invalid without a body' do
    post = FactoryBot.build(:post, body: nil)
    expect(post).not_to be_valid
    expect(post.errors[:body]).to include("can't be blank")
  end
end

# Use describe and it blocks as shown in the lessons.
