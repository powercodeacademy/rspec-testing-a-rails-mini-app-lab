require "rails_helper"

RSpec.describe Post, type: :model do
  let(:user) { FactoryBot.create(:user) }
  let(:post) { FactoryBot.build(:post, user: user) }

  it { should belong_to(:user) }

  it "validates presence of title" do
    post.title = nil

    expect(post).not_to be_valid
  end

  it "validates presence of body" do
    post.body = nil

    expect(post).not_to be_valid
  end
end