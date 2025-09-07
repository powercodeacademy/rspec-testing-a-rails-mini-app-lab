RSpec.describe Post, type: :model do
  let!(:user) { FactoryBot.create(:user, email: 'DaphineDoo@example.com') }
  let(:post) { FactoryBot.build(:post, user: user) }

  it { should belong_to(:user) }
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:body) }

  it 'has valid attributes' do
    expect(post).to be_valid
  end

  it 'is invalid without a title' do
    post.title = nil
    expect(post).not_to be_valid
    expect(post.errors[:title]).to include("can't be blank")
  end

  it 'is invalid without a body' do
    post.body = nil
    expect(post).not_to be_valid
    expect(post.errors[:body]).to include("can't be blank")
  end
end
