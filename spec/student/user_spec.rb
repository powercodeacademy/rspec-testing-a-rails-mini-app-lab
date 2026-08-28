RSpec.describe User, type: :model do
  let(:user) { FactoryBot.build(:user) }

  it "is valid with a name and email" do
    expect(user).to be_valid
  end

  it "validates presence of name" do
    user.name = nil
    expect(user).not_to be_valid
  end

  it "validates presence of email" do
    user.email = nil
    expect(user).not_to be_valid
  end

  it "validates uniqueness of email" do
    FactoryBot.create(:user, email: "dupe@example.com")
    duplicate_user = FactoryBot.build(:user, email: "dupe@example.com")
    expect(duplicate_user).not_to be_valid
  end

  it "has many posts" do
    association = User.reflect_on_association(:posts)
    expect(association.macro).to eq(:has_many)
  end

  it "destroys associated posts when destroyed" do
    user = FactoryBot.create(:user)
    FactoryBot.create(:post, user: user)
    expect { user.destroy }.to change(Post, :count).by(-1)
  end
end