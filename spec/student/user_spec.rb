require 'rails_helper'

RSpec.describe User, type: :model do
  let(:user) { FactoryBot.build(:user) }

  it 'validates presence of name' do
    should validate_presence_of(:name)
  end

  it 'validates presence of email' do
    should validate_presence_of(:email)
  end

  it 'validates uniqueness of email' do
    should validate_uniqueness_of(:email)
  end

  it 'has many posts' do
    should have_many(:posts)
  end
end
