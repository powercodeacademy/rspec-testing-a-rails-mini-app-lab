require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    subject { FactoryBot.build(:user) }

    it 'is valid with a name and email' do
      expect(subject).to be_valid
    end

    it 'validates the presence of name' do
      subject.name = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:name]).to include("can't be blank")
    end

    it 'validates the uniqueness of email' do
      FactoryBot.create(:user, email: subject.email)
      expect(subject).not_to be_valid
      expect(subject.errors[:email]).to include('has already been taken')
    end
  end

  describe 'associations' do
    it 'has_many :posts' do
      user = FactoryBot.create(:user)
      post1 = FactoryBot.create(:post, user: user)
      post2 = FactoryBot.create(:post, user: user)

      expect(user.posts).to include(post1, post2)
    end
  end
end
