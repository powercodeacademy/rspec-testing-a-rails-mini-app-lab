# frozen_string_literal: true

RSpec.describe Post, type: :model do
  let(:user) { FactoryBot.create(:user) }
  let(:post) { FactoryBot.build(:post, user: user) }

  it "is valid with a title, body, and user" do
    expect(post).to be_valid
  end

  it "validates presence of title" do
    post.title = nil
    expect(post).not_to be_valid
  end

  it "validates presence of body" do
    post.body = nil
    expect(post).not_to be_valid
  end

  it "belongs to a user" do
    association = Post.reflect_on_association(:user)
    expect(association.macro).to eq(:belongs_to)
  end
end