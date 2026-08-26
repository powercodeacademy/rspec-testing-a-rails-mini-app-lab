require 'rails_helper'

RSpec.describe Post, type: :model do
  describe 'validations' do
    let(:post) { FactoryBot.build(:post) }

    it 'is valid with a title, body, and user' do
      expect(post).to be_valid
    end

    it 'validates the presence of title' do
      post.title = nil
      expect(post).not_to be_valid
      expect(post.errors[:title]).to include("can't be blank")
    end

    it 'validates the presence of body' do
      post.body = nil
      expect(post).not_to be_valid
      expect(post.errors[:body]).to include("can't be blank")
    end
  end

  describe 'associations' do
    it 'belongs_to :user' do
      user = FactoryBot.create(:user)
      post = FactoryBot.create(:post, user: user)

      expect(post.user).to eq(user)
    end
  end
end
