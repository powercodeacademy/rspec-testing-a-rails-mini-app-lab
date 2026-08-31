require 'rails_helper'

RSpec.describe Post, type: :model do
  let(:post) { FactoryBot.build(:post) }

  it 'validates presence of title' do
    should validate_presence_of(:title)
  end

  it 'validates presence of body' do
    should validate_presence_of(:body)
  end

  it 'belongs to a user' do
    should belong_to(:user)
  end
end
